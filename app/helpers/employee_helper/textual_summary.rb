module EmployeeHelper::TextualSummary
  include TextualMixins::TextualGroupTags

  def textual_group_properties
    TextualGroup.new(
      _("Properties"),
      %i[employee_id name role email]
    )
  end

  def textual_employee_id
    {:label => _("Employee ID"), :value => @record.employee_id}
  end

  def textual_name
    {:label => _("Employee Name"), :value => @record.name}
  end

  def textual_role
    {:label => _("Role"), :value => @record.role}
  end

  def textual_email
    {:label => _("Email"), :value => @record.email}
  end
end
