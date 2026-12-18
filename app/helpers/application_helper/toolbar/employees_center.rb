class ApplicationHelper::Toolbar::EmployeesCenter < ApplicationHelper::Toolbar::Basic
  button_group('employee_vmdb', [
    select(
      :employee_vmdb_choice,
      nil,
      t = N_('Configuration'),
      t,
      :items => [
        button(
          :employee_new,
          'pficon pficon-add-circle-o fa-lg',
          N_('Add a new Employee'),
          N_('Create an Employee')
        ),
        button(
          :employee_show,
          'pficon pficon-info fa-lg',
          N_('Select a single Employee to view'),
          N_('View the selected Employee'),
          :url_parms    => "main_div",
          :send_checked => true,
          :enabled      => false,
          :onwhen       => "1"
        ),
        button(
          :employee_edit,
          'pficon pficon-edit fa-lg',
          N_('Select a single Employee to edit'),
          N_('Edit the selected Employee'),
          :url_parms    => "main_div",
          :send_checked => true,
          :enabled      => false,
          :onwhen       => "1"
        ),
        button(
          :employee_delete,
          'pficon pficon-delete fa-lg',
          N_('Select one or more Employees to delete'),
          N_('Delete selected Employees'),
          :url_parms    => "main_div",
          :send_checked => true,
          :confirm      => N_("Delete all selected Employees?"),
          :enabled      => false,
          :onwhen       => "1+"
        )
      ]
    )
  ])
end
