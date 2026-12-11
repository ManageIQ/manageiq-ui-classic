module HpcNodeHelper::TextualSummary
  include TextualMixins::TextualGroupTags

  #
  # Groups
  #

  def textual_group_properties
    TextualGroup.new(
      _("Properties"),
      %i[
        name
        state
        state_flags
        native_state
        state_reason
        cpus
        memory
        gpus
        power_state
        origin
      ]
    )
  end

  def textual_group_relationships
    TextualGroup.new(
      _("Relationships"),
      %i[ems queues jobs lives_on]
    )
  end

  #
  # Items
  #

  def textual_name
    {:label => _("Name"), :value => @record.name}
  end

  def textual_state
    {:label => _("State"), :value => @record.state}
  end

  def textual_state_flags
    return nil if @record.state_flags.blank?

    {:label => _("Flags"), :value => @record.state_flags.join(", ")}
  end

  def textual_native_state
    {:label => _("Native State"), :value => @record.native_state}
  end

  def textual_state_reason
    {:label => _("State Reason"), :value => @record.state_reason}
  end

  def textual_cpus
    {:label => _("CPUs"), :value => @record.cpus}
  end

  def textual_memory
    return nil if @record.memory_bytes.blank?

    {:label => _("Memory"), :value => number_to_human_size(@record.memory_bytes)}
  end

  def textual_gpus
    {:label => _("GPUs"), :value => @record.gpus}
  end

  def textual_power_state
    {:label => _("Power State"), :value => @record.power_state}
  end

  def textual_origin
    {:label => _("Origin"), :value => @record.origin}
  end

  def textual_ems
    textual_link(@record.ext_management_system)
  end

  def textual_queues
    textual_link(@record.hpc_queues, :label => _("Queues"))
  end

  def textual_jobs
    textual_link(@record.hpc_jobs, :label => _("Jobs"))
  end

  def textual_lives_on
    return nil if @record.lives_on.nil?

    textual_link(@record.lives_on, :label => _("Runs on"))
  end
end
