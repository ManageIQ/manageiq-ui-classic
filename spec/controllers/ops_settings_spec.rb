describe OpsController do
  context "OpsSettings::Schedules" do
    let(:user) { FactoryBot.create(:user, :features => %w(schedule_enable schedule_disable)) }
    before do
      login_as user
      allow(User).to receive(:server_timezone).and_return("UTC")
    end

    context "no schedules selected" do
      before do
        silence_warnings { OpsController::Settings::Schedules::STGROOT = 'ST'.freeze }

        allow(controller).to receive(:find_checked_items).and_return([])
      end

      it "#schedule_enable" do
        expect { controller.schedule_enable }.to raise_error("Can't access records without an id")
      end

      it "#schedule_disable" do
        expect { controller.schedule_disable }.to raise_error("Can't access records without an id")
      end
    end

    context "normal case" do
      before do
        server = double
        allow(server).to receive_messages(:zone_id => 1)
        allow(MiqServer).to receive(:my_server).and_return(server)

        @sch = FactoryBot.create(:miq_schedule)
        silence_warnings { OpsController::Settings::Schedules::STGROOT = 'ST'.freeze }

        controller.params["check_#{@sch.id}"] = '1'
        expect(controller).to receive(:render).never
        expect(controller).to receive(:schedule_build_list)
        expect(controller).to receive(:settings_get_info)
        expect(controller).to receive(:replace_right_cell)
      end

      it "doesn't update schedules that don't change" do
        # set it to disabled
        @sch.update_attribute(:enabled, false)

        # enable the schedule and save it
        controller.schedule_disable
        expect(controller.send(:flash_errors?)).not_to be_truthy

        @sch.reload

        # assert that it's disabled
        expect(@sch).not_to be_enabled
      end

      it "#schedule_enable" do
        # set it to disabled
        @sch.update_attribute(:enabled, false)

        # enable the schedule and save it
        controller.schedule_enable
        expect(controller.send(:flash_errors?)).not_to be_truthy

        @sch.reload

        # assert that it's enabled
        expect(@sch).to be_enabled
      end

      it "#schedule_disable" do
        # set it to enabled
        @sch.update_attribute(:enabled, true)

        # disable the schedule and save it
        controller.schedule_disable
        expect(controller.send(:flash_errors?)).not_to be_truthy

        @sch.reload

        # assert that it's disabled
        expect(@sch).not_to be_enabled
      end
    end

    context "schedule addition" do
      before do
        EvmSpecHelper.create_guid_miq_server_zone
        expect(controller).to receive(:render)
        @schedule = FactoryBot.create(:miq_schedule, :userid => user.userid, :resource_type => "Vm")
        @params = {
          :action      => "schedule_edit",
          :button      => "add",
          :description => "description01",
          :enabled     => "on",
          :filter_typ  => "all",
          :action_typ  => "vm",
          :timer_typ   => "Once",
          :time_zone   => "UTC",
          :start_hour  => "0",
          :start_min   => "0",
          :start_date  => 2.days.from_now.utc.strftime("%m/%d/%Y")
        }
        allow(controller).to receive(:assert_privileges)
      end

      after(:each) do
        expect(response.status).to eq(200)
      end

      it "#does not allow duplicate names when adding" do
        @params[:id] = "new"
        @params[:name] = @schedule.name
        controller.params = @params
        controller.send(:schedule_edit)
        expect(controller.send(:flash_errors?)).to be_truthy
        expect(assigns(:flash_array).first[:message]).to include("Name has already been taken")
      end

      it "#does not allow duplicate names when editing" do
        @params[:id] = @schedule.id
        @params[:name] = "schedule01"
        controller.params = @params
        FactoryBot.create(:miq_schedule, :name => @params[:name], :userid => user.userid, :resource_type => "Vm")
        controller.send(:schedule_edit)
        expect(controller.send(:flash_errors?)).to be_truthy
        expect(assigns(:flash_array).first[:message]).to include("Name has already been taken")
      end
    end
  end

  render_views
  context "OpsController::Settings" do
    context "zone addition" do
      let(:user) { FactoryBot.create(:user, :features => %w(zone_edit zone_new)) }
      before do
        login_as user
        allow(controller).to receive(:data_for_breadcrumbs).and_return({})
      end
    end
  end

  context "replace_right_cell" do
    before do
      miq_server = EvmSpecHelper.local_miq_server
      MiqRegion.seed
      expect(MiqRegion.my_region.zones).to eq([miq_server.zone])
    end

    it "it renders replace_right_cell" do
      controller.instance_variable_set(:@sb,
                                       :trees         => {:settings_tree => {:open_nodes => []}},
                                       :active_accord => 'active_accord',
                                       :active_tab    => 'settings_server',
                                       :active_tree   => :settings_tree)
      allow(controller).to receive(:x_node).and_return('xx-svr')
      allow(controller).to receive(:data_for_breadcrumbs).and_return({})
      expect(controller).to receive(:x_active_tree_replace_cell)
      expect(controller).to receive(:replace_explorer_trees)
      expect(controller).to receive(:rebuild_toolbars)
      expect(controller).to receive(:handle_bottom_cell)
      expect(controller).to receive(:extra_js_commands)
      expect(controller).to receive(:render)
      controller.send(:replace_right_cell, :nodetype => 'svr', :replace_trees => [:settings])
      expect(response.status).to eq(200)
    end
  end

  describe "#handle_bottom_cell" do
    let(:presenter) { ExplorerPresenter.new }

    before do
      controller.instance_variable_set(:@sb, {})
    end

    it "hides form_buttons_div for schedule edit (se) when in_a_form is true" do
      controller.instance_variable_set(:@in_a_form, true)
      controller.send(:handle_bottom_cell, "se", presenter, {})
      expect(presenter.for_render[:setVisibility][:form_buttons_div]).to be(false)
    end

    it "hides form_buttons_div for zone edit (ze) when in_a_form is true" do
      controller.instance_variable_set(:@in_a_form, true)
      controller.send(:handle_bottom_cell, "ze", presenter, {})
      expect(presenter.for_render[:setVisibility][:form_buttons_div]).to be(false)
    end
  end

  describe "#rebuild_toolbars" do
    let(:presenter) { ExplorerPresenter.new }

    it "does not build center toolbar when in_a_form is true" do
      controller.instance_variable_set(:@in_a_form, true)
      expect(controller).not_to receive(:build_toolbar)
      controller.send(:rebuild_toolbars, presenter)
    end
  end
end
