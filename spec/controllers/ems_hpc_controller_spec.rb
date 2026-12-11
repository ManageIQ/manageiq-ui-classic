describe EmsHpcController do
  let!(:server) { EvmSpecHelper.local_miq_server(:zone => zone) }
  let(:zone) { FactoryBot.build(:zone) }
  let(:ems) { FactoryBot.create(:ems_hpc, :name => "Test HPC Manager") }

  it_behaves_like "controller with custom buttons"

  describe "model and table" do
    it "uses the HPC manager model and ems_hpc table" do
      expect(described_class.model).to eq(ManageIQ::Providers::HpcManager)
      expect(described_class.table_name).to eq("ems_hpc")
    end
  end

  context "with all features" do
    render_views

    before do
      stub_user(:features => :all)
      setup_zone
    end

    describe "#index" do
      it "redirects to show_list" do
        get :index
        expect(response.status).to eq(302)
        expect(response).to redirect_to(:action => 'show_list')
      end
    end

    describe "#show_list" do
      it "renders the empty state without providers" do
        session[:settings] = {:default_search => 'foo', :views => {}, :perpage => {:list => 10}}
        get :show_list
        expect(response.status).to eq(200)
        expect(response.body).to include("Add an HPC Provider")
      end

      it "renders the list and the HPC providers toolbar" do
        ems
        session[:settings] = {:default_search => 'foo', :views => {}, :perpage => {:list => 10}}
        expect(ApplicationHelper::Toolbar::EmsHpcsCenter).to receive(:definition).and_call_original
        get :show_list
        expect(response.status).to eq(200)
        expect(response.body).not_to be_empty
      end
    end

    describe "#show" do
      it "renders the summary screen and the HPC provider toolbar" do
        expect(ApplicationHelper::Toolbar::EmsHpcCenter).to receive(:definition).and_call_original
        get :show, :params => {:id => ems.id}
        expect(response.status).to eq(200)
        expect(response).to render_template('shared/views/ems_common/show')
        expect(assigns(:breadcrumbs).last).to eq(:name => "Test HPC Manager (Summary)",
                                                 :url  => "/ems_hpc/show/#{ems.id}")
      end

      it "renders the relationship counts" do
        get :show, :params => {:id => ems.id}
        expect(response.body).to include("Queues")
        expect(response.body).to include("Nodes")
        expect(response.body).to include("Jobs")
      end

      it "renders nested hpc_nodes list" do
        FactoryBot.create(:hpc_node, :ext_management_system => ems)
        session[:settings] = {:default_search => 'foo', :views => {}, :perpage => {:list => 10}}
        expect(ApplicationHelper::Toolbar::HpcNodesCenter).to receive(:definition).and_call_original
        get :show, :params => {:id => ems.id, :display => 'hpc_nodes'}
        expect(response.status).to eq(200)
        expect(response).to render_template('layouts/_gtl')
      end
    end

    describe "#new" do
      it "renders the ProviderForm with the hpc kind" do
        get :new
        expect(response.status).to eq(200)
        expect(response.body).to include("ProviderForm")
        expect(response.body).to include("hpc")
      end
    end

    describe "#edit" do
      it "renders the ProviderForm for the provider" do
        get :edit, :params => {:id => ems.id}
        expect(response.status).to eq(200)
        expect(response.body).to include("ProviderForm")
        expect(response.body).to include(ems.id.to_s)
      end
    end

    describe "#button" do
      it "refreshes the provider" do
        post :button, :params => {:id => ems.id, :pressed => "ems_hpc_refresh"}
        expect(response.status).to eq(200)
      end

      it "edits tags" do
        post :button, :params => {:miq_grid_checks => ems.id, :pressed => "ems_hpc_tag"}
        expect(response.status).to eq(200)
      end

      it "manages policies" do
        allow(controller).to receive(:protect_build_tree).and_return(nil)
        controller.instance_variable_set(:@protect_tree, double(:name => "name", :locals_for_render => {}))

        post :button, :params => {:miq_grid_checks => ems.id, :pressed => "ems_hpc_protect"}
        expect(response.status).to eq(200)

        get :protect
        expect(response.status).to eq(200)
        expect(response).to render_template('shared/views/protect')
      end

      it "redirects to the edit screen" do
        post :button, :params => {:id => ems.id, :pressed => "ems_hpc_edit"}
        expect(response.status).to eq(200)
        expect(response.body).to include("/ems_hpc/#{ems.id}/edit")
      end
    end
  end

  context "without features" do
    before do
      EvmSpecHelper.create_guid_miq_server_zone
      MiqProductFeature.seed_features
      login_as FactoryBot.create(:user, :features => "none")
    end

    it "denies show_list" do
      get :show_list
      expect(response).to redirect_to(:controller => 'dashboard', :action => 'auth_error')
    end

    it "denies show" do
      get :show, :params => {:id => ems.id}
      expect(response).to redirect_to(:controller => 'dashboard', :action => 'auth_error')
    end

    it "denies new" do
      get :new
      expect(response).to redirect_to(:controller => 'dashboard', :action => 'auth_error')
    end

    it "denies edit" do
      get :edit, :params => {:id => ems.id}
      expect(response).to redirect_to(:controller => 'dashboard', :action => 'auth_error')
    end

    it "denies the delete button" do
      post :button, :params => {:id => ems.id, :pressed => "ems_hpc_delete"}
      expect(assigns(:flash_array)).to include(a_hash_including(:message => "The user is not authorized for this task or item.", :level => :error))
      expect(ManageIQ::Providers::HpcManager.exists?(ems.id)).to be(true)
    end
  end

  describe "menu" do
    it "has a menu_section of hpc" do
      expect(described_class.instance_variable_get(:@section_id)).to eq(:hpc)
    end
  end
end
