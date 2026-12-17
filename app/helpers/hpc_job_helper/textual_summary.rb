module HpcJobHelper::TextualSummary
  include TextualMixins::TextualGroupTags

  #
  # Groups
  #

  def textual_group_properties
    TextualGroup.new(
      _("Properties"),
      %i[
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
    )
  end

  def textual_group_relationships
    TextualGroup.new(
      _("Relationships"),
      %i[ems queue nodes]
    )
  end

  #
  # Items
  #

  def textual_ems_ref
    {:label => _("Job ID"), :value => @record.ems_ref}
  end

  def textual_name
    {:label => _("Name"), :value => @record.name}
  end

  def textual_user_name
    {:label => _("User"), :value => @record.user_name}
  end

  def textual_state
    {:label => _("State"), :value => @record.state}
  end

  def textual_native_state
    {:label => _("Native State"), :value => @record.native_state}
  end

  def textual_state_reason
    {:label => _("State Reason"), :value => @record.state_reason}
  end

  def textual_array_job_id
    val = @record.try(:array_job_ref) || @record.try(:array_job_id)
    return nil if val.blank?

    {:label => _("Array Job ID"), :value => val}
  end

  def textual_array_task_id
    val = @record.try(:array_task_ref) || @record.try(:array_task_id)
    return nil if val.blank?

    {:label => _("Array Task ID"), :value => val}
  end

  def textual_requested_cpus
    {:label => _("Requested CPUs"), :value => @record.requested_cpus}
  end

  def textual_requested_memory
    return nil if @record.requested_memory_bytes.blank?

    {:label => _("Requested Memory"), :value => number_to_human_size(@record.requested_memory_bytes)}
  end

  def textual_requested_gpus
    {:label => _("Requested GPUs"), :value => @record.requested_gpus}
  end

  def textual_requested_nodes
    {:label => _("Requested Nodes"), :value => @record.requested_nodes}
  end

  def textual_native_node_list
    return nil if @record.native_node_list.blank?

    {:label => _("Node List"), :value => @record.native_node_list}
  end

  def textual_submitted_on
    return nil if @record.submitted_on.blank?

    {:label => _("Submitted"), :value => format_timezone(@record.submitted_on)}
  end

  def textual_started_on
    return nil if @record.started_on.blank?

    {:label => _("Started"), :value => format_timezone(@record.started_on)}
  end

  def textual_finished_on
    return nil if @record.finished_on.blank?

    {:label => _("Finished"), :value => format_timezone(@record.finished_on)}
  end

  def textual_exit_code
    return nil if @record.exit_code.blank?

    {:label => _("Exit Code"), :value => @record.exit_code}
  end

  def textual_ems
    textual_link(@record.ext_management_system)
  end

  def textual_queue
    textual_link(@record.hpc_queue, :label => _("Queue"))
  end

  def textual_nodes
    textual_link(@record.hpc_nodes, :label => _("Nodes"))
  end
end
