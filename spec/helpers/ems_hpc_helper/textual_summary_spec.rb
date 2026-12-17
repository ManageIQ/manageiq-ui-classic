describe EmsHpcHelper::TextualSummary do
  before do
    instance_variable_set(:@record, FactoryBot.create(:ems_hpc))
    allow(self).to receive(:textual_authentications).and_return([])
  end

  include_examples "textual_group", "Properties", %i[name type hostname port api_version]

  include_examples "textual_group", "Relationships", %i[hpc_queues hpc_nodes hpc_jobs custom_button_events]

  include_examples "textual_group", "Status", %i[refresh_status refresh_date]

  include_examples "textual_group_smart_management", %i[zone]

  describe "#textual_api_version" do
    it "is nil without an api_version" do
      expect(textual_api_version).to be_nil
    end

    it "shows the scheduler version" do
      @record.api_version = "24.05"
      expect(textual_api_version).to eq(:label => "Scheduler Version", :value => "24.05")
    end
  end
end
