describe HpcJobHelper::TextualSummary do
  before do
    instance_variable_set(:@record, FactoryBot.create(:hpc_job))
  end

  include_examples "textual_group", "Properties", %i[
    ems_ref
    name
    user_name
    state
    native_state
    state_reason
    array_job_id
    array_task_id
    requested_cpus
    requested_memory
    requested_gpus
    requested_nodes
    native_node_list
    submitted_on
    started_on
    finished_on
    exit_code
  ]

  include_examples "textual_group", "Relationships", %i[ems queue nodes]

  describe "#textual_group_tags" do
    it "renders the tags group" do
      expect(textual_group_tags).to be_kind_of(TextualTags)
      expect(textual_group_tags.title).to eq("Smart Management")
      expect(textual_group_tags.items).to eq(%i[tags])
    end
  end

  describe "#textual_array_job_id" do
    it "is nil without array_job_ref" do
      expect(textual_array_job_id).to be_nil
    end

    it "shows array_job_id when array_job_ref is present" do
      @record.array_job_ref = "12345"
      expect(textual_array_job_id).to eq(:label => "Array Job ID", :value => "12345")
    end
  end

  describe "#textual_requested_memory" do
    it "is nil without requested_memory_bytes" do
      expect(textual_requested_memory).to be_nil
    end

    it "formats requested_memory_bytes" do
      @record.requested_memory_bytes = 8.gigabytes
      expect(textual_requested_memory).to eq(:label => "Requested Memory", :value => "8 GB")
    end
  end
end
