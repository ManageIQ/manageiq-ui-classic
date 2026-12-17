describe HpcQueueHelper::TextualSummary do
  before do
    instance_variable_set(:@record, FactoryBot.create(:hpc_queue))
  end

  include_examples "textual_group", "Properties", %i[name accepts_jobs dispatches_jobs is_default native_status max_run_time priority]

  include_examples "textual_group", "Relationships", %i[ems nodes jobs]

  describe "#textual_group_tags" do
    it "renders the tags group" do
      expect(textual_group_tags).to be_kind_of(TextualTags)
      expect(textual_group_tags.title).to eq("Smart Management")
      expect(textual_group_tags.items).to eq(%i[tags])
    end
  end

  describe "#textual_max_run_time" do
    it "is nil without a max_run_time" do
      expect(textual_max_run_time).to be_nil
    end

    it "shows human duration with max_run_time" do
      @record.max_run_time = 3600
      expect(textual_max_run_time).to eq(:label => "Max Run Time", :value => "about 1 hour")
    end
  end
end
