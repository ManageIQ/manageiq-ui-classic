class HpcJobController < ApplicationController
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
    _("Jobs")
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
        {:title => _("Jobs"), :url => controller_url},
      ],
    }
  end

  def download_summary_pdf
    assert_privileges('hpc_job_show')
    super
  end

  def download_data
    assert_privileges('hpc_job_show_list')
    super
  end

  private

  def textual_group_list
    [%i[properties relationships], %i[tags]]
  end
  helper_method :textual_group_list

  feature_for_actions "#{controller_name}_show_list", *ADV_SEARCH_ACTIONS

  toolbar :hpc_job, :hpc_jobs

  # needed to highlight the selected menu section
  menu_section :hpc
end
