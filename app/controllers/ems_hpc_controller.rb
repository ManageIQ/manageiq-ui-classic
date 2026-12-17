class EmsHpcController < ApplicationController
  include Mixins::GenericListMixin
  include Mixins::GenericShowMixin
  include Mixins::EmsCommon
  include Mixins::GenericSessionMixin
  include Mixins::BreadcrumbsMixin

  before_action :check_privileges
  before_action :get_session_data
  after_action :cleanup_action
  after_action :set_session_data

  def self.model
    ManageIQ::Providers::HpcManager
  end

  def self.table_name
    @table_name ||= "ems_hpc"
  end

  def breadcrumb_name(_model)
    _('HPC Providers')
  end

  def new
    assert_privileges("#{permission_prefix}_new")
    @ems = model.new
    @in_a_form = true
    session[:changed] = nil
    drop_breadcrumb(:name => _("Add New HPC Provider"),
                    :url  => "/#{controller_name}/new")
  end

  # Show the main MS list view
  def show_list
    opts = {:layout => "ems_hpc", :model => model}
    process_show_list(opts)
  end

  def download_data
    assert_privileges('ems_hpc_show_list')
    super
  end

  def download_summary_pdf
    assert_privileges('ems_hpc_show')
    super
  end

  def breadcrumbs_options
    {
      :breadcrumbs => [
        {:title => _("Compute")},
        {:title => _("HPC")},
        {:title => _("Providers"), :url => controller_url},
      ],
    }
  end

  private

  def textual_group_list
    [
      %i[properties status],
      %i[relationships smart_management]
    ]
  end
  helper_method :textual_group_list

  menu_section :hpc
  feature_for_actions "#{controller_name}_show_list", *ADV_SEARCH_ACTIONS
  has_custom_buttons
end
