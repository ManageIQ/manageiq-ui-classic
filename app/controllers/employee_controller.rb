class EmployeeController < ApplicationController
  before_action :check_privileges
  before_action :get_session_data
  after_action :cleanup_action
  after_action :set_session_data

  include Mixins::GenericListMixin
  include Mixins::GenericButtonMixin
  include Mixins::GenericFormMixin
  include Mixins::GenericSessionMixin
  include Mixins::GenericShowMixin
  include Mixins::BreadcrumbsMixin

  def self.model
    Employee
  end

  def button
    case params[:pressed]
    when "employee_new"
      javascript_redirect(:action => "new")
    when "employee_edit"
      javascript_redirect(:action => "edit", :id => checked_item_id)
    when "employee_show"
      javascript_redirect(:action => "show", :id => checked_item_id)
    when "employee_delete"
      delete_employees
    else
      super
    end
  end

  def show_list
    assert_privileges("employee_show_list")
    @showtype = "main"
    process_show_list
  end

  def new
    assert_privileges("employee_new")
    @in_a_form = true
    drop_breadcrumb(:name => _("Add New Employee"), :url => "/employee/new")
  end

  def edit
    assert_privileges("employee_edit")
    @employee = find_record_with_rbac(Employee, params[:id])
    @in_a_form = true
    drop_breadcrumb(
      :name => _("Edit Employee \"%{name}\"") % {:name => @employee.name},
      :url  => "/employee/edit/#{@employee.id}"
    )
  end

  def delete_employees
    assert_privileges("employee_delete")
    employees = find_records_with_rbac(Employee, checked_or_params)
    employees.each(&:destroy)
    add_flash(_("Selected Employees were deleted."))

    javascript_redirect(:action => "show_list")
  end

  private

  def textual_group_list
    [%i[properties]]
  end
  helper_method :textual_group_list

  def breadcrumbs_options
    {
      :breadcrumbs => [
        {:title => _("Employees"), :url => controller_url},
      ],
      :record_info => @employee,
    }.compact
  end

  feature_for_actions "#{controller_name}_show_list", *ADV_SEARCH_ACTIONS
end