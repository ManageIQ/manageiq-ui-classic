describe HpcQueueController do
  let!(:server) { EvmSpecHelper.local_miq_server(:zone => zone) }
  let(:zone) { FactoryBot.build(:zone) }
  let(:ems) { FactoryBot.create(:ems_hpc, :name => "Test HPC Manager") }
  let(:hpc_queue) { FactoryBot.create(:hpc_queue, :name => "Test Queue", :ext_management_system => ems) }

  describe "model and table" do
    it "uses the HPC queue model and hpc_queue table" do
      expect(described_class.model).to eq(HpcQueue)
      expect(described_class.table_name).to eq("hpc_queue")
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
      it "renders the list and the HPC queues toolbar" do
        hpc_queue
        session[:settings] = {:default_search => 'foo', :views => {}, :perpage => {:list => 10}}
        expect(ApplicationHelper::Toolbar::HpcQueuesCenter).to receive(:definition).and_call_original
        get :show_list
        expect(response.status).to eq(200)
        expect(response.body).not_to be_empty
      end
    end

    describe "#show" do
      it "renders the summary screen and the HPC queue toolbar" do
        expect(ApplicationHelper::Toolbar::HpcQueueCenter).to receive(:definition).and_call_original
        get :show, :params => {:id => hpc_queue.id}
        expect(response.status).to eq(200)
        expect(response).to render_template('layouts/_textual_groups_generic')
        expect(assigns(:breadcrumbs).last).to eq(:name => "Test Queue (Summary)",
                                                 :url  => "/hpc_queue/show/#{hpc_queue.id}")
      end
    end

    describe "#button" do
      it "edits tags" do
        post :button, :params => {:miq_grid_checks => hpc_queue.id, :pressed => "hpc_queue_tag"}
        expect(response.status).to eq(200)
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
      get :show, :params => {:id => hpc_queue.id}
      expect(response).to redirect_to(:controller => 'dashboard', :action => 'auth_error')
    end
  end

  describe "menu" do
    it "has a menu_section of hpc" do
      expect(described_class.instance_variable_get(:@section_id)).to eq(:hpc)
    end
  end
end
