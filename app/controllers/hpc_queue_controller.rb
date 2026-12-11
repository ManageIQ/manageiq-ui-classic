class HpcQueueController < ApplicationController
  include Mixins::GenericListMixin
  include Mixins::GenericShowMixin
  include Mixins::GenericSessionMixin
  include Mixins::BreadcrumbsMixin
  include Mixins::GenericFormMixin
  include Mixins::GenericButtonMixin

  before_action :check_privileges
  before_action :get_session_data
  after_action :cleanup_action
  after_action :set_session_data

  def breadcrumb_name(_model)
    _("Queues")
  end

  def show
    @breadcrumbs.clear if params[:id].nil?
    super
  end

  def breadcrumbs_options
    {
      :breadcrumbs => [
        {:title => _("Compute")},
        {:title => _("HPC")},
        {:title => _("Queues"), :url => controller_url},
      ],
    }
  end

  def download_summary_pdf
    assert_privileges('hpc_queue_show')
    super
  end

  def download_data
    assert_privileges('hpc_queue_show_list')
    super
  end

  private

  def textual_group_list
    [%i[properties relationships], %i[tags]]
  end
  helper_method :textual_group_list

  feature_for_actions "#{controller_name}_show_list", *ADV_SEARCH_ACTIONS

  toolbar :hpc_queue, :hpc_queues

  # needed to highlight the selected menu section
  menu_section :hpc
end
