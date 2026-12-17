require "routing/shared_examples"

describe EmsHpcController do
  let(:controller_name) { "ems_hpc" }

  it_behaves_like "A controller that has dialog runner routes"
  it_behaves_like "A controller that has download_data routes"
  it_behaves_like "A controller that has policy protect routes"
  it_behaves_like "A controller that has tagging routes"

  %w[
    dialog_load
    new
    show_list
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
    save_default_search
    show
    show_list
  ].each do |task|
    describe "##{task}" do
      it 'routes with POST' do
        expect(post("/#{controller_name}/#{task}")).to route_to("#{controller_name}##{task}")
      end
    end
  end

  describe "#index" do
    it "routes with GET" do
      expect(get("/#{controller_name}")).to route_to("#{controller_name}#index")
    end
  end

  it "defines restful path helpers" do
    expect(get("/ems_hpc/1")).to route_to("ems_hpc#show", :id => "1")
    expect(get("/ems_hpc/1/edit")).to route_to("ems_hpc#edit", :id => "1")
  end
end
