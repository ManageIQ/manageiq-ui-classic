require "routing/shared_examples"

describe HpcQueueController do
  let(:controller_name) { "hpc_queue" }

  it_behaves_like "A controller that has download_data routes"
  it_behaves_like "A controller that has tagging routes"

  %w[
    show_list
    show
    index
  ].each do |task|
    describe "##{task}" do
      it 'routes with GET' do
        expect(get("/#{controller_name}/#{task}")).to route_to("#{controller_name}##{task}")
      end
    end
  end

  %w[
    button
    listnav_search_selected
    quick_search
    show_list
  ].each do |task|
    describe "##{task}" do
      it 'routes with POST' do
        expect(post("/#{controller_name}/#{task}")).to route_to("#{controller_name}##{task}")
      end
    end
  end
end
