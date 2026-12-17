module HpcQueueHelper::TextualSummary
  include TextualMixins::TextualGroupTags

  #
  # Groups
  #

  def textual_group_properties
    TextualGroup.new(
      _("Properties"),
      %i[
        name
        accepts_jobs
        dispatches_jobs
        is_default
        native_status
        max_run_time
        priority
      ]
    )
  end

  def textual_group_relationships
    TextualGroup.new(
      _("Relationships"),
      %i[ems nodes jobs]
    )
  end

  #
  # Items
  #

  def textual_name
    {:label => _("Name"), :value => @record.name}
  end

  def textual_accepts_jobs
    {:label => _("Accepts Jobs"), :value => @record.accepts_jobs}
  end

  def textual_dispatches_jobs
    {:label => _("Dispatches Jobs"), :value => @record.dispatches_jobs}
  end

  def textual_is_default
    {:label => _("Default Queue"), :value => @record.is_default}
  end

  def textual_native_status
    {:label => _("Native Status"), :value => @record.native_status}
  end

  def textual_max_run_time
    return nil if @record.max_run_time.blank?

    {:label => _("Max Run Time"), :value => distance_of_time_in_words(@record.max_run_time)}
  end

  def textual_priority
    {:label => _("Priority"), :value => @record.priority}
  end

  def textual_ems
    textual_link(@record.ext_management_system)
  end

  def textual_nodes
    textual_link(@record.hpc_nodes, :label => _("Nodes"))
  end

  def textual_jobs
    textual_link(@record.hpc_jobs, :label => _("Jobs"))
  end
end
