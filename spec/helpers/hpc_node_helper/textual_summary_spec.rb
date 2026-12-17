describe HpcNodeHelper::TextualSummary do
  include ApplicationHelper

  before do
    instance_variable_set(:@record, FactoryBot.create(:hpc_node))
  end

  include_examples "textual_group", "Properties", %i[name state state_flags native_state state_reason cpus memory gpus power_state origin]

  include_examples "textual_group", "Relationships", %i[ems queues jobs lives_on]

  describe "#textual_group_tags" do
    it "renders the tags group" do
      expect(textual_group_tags).to be_kind_of(TextualTags)
      expect(textual_group_tags.title).to eq("Smart Management")
      expect(textual_group_tags.items).to eq(%i[tags])
    end
  end

  describe "#textual_memory" do
    it "is nil without memory_bytes" do
      expect(textual_memory).to be_nil
    end

    it "formats memory_bytes" do
      @record.memory_bytes = 16.gigabytes
      expect(textual_memory).to eq(:label => "Memory", :value => "16 GB")
    end
  end

  describe "#textual_state_flags" do
    it "is nil without state_flags" do
      expect(textual_state_flags).to be_nil
    end

    it "joins state_flags" do
      @record.state_flags = %w[idle maint]
      expect(textual_state_flags).to eq(:label => "Flags", :value => "idle, maint")
    end
  end

  describe "#textual_lives_on" do
    it "is nil without lives_on" do
      expect(textual_lives_on).to be_nil
    end

    it "shows runs on link when lives_on is present" do
      allow(self).to receive(:role_allows?).and_return(true)
      vm = FactoryBot.create(:vm_vmware)
      @record.lives_on = vm
      expect(textual_lives_on).to include(:label => "Runs on")
    end
  end
end
