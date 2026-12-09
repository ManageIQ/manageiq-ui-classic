module EmsHpcHelper::TextualSummary
  include TextualMixins::TextualRefreshStatus
  include TextualMixins::TextualCustomButtonEvents
  include TextualMixins::TextualZone

  #
  # Groups
  #

  def textual_group_properties
    TextualGroup.new(_("Properties"), %i[name type hostname port api_version])
  end

  def textual_group_relationships
    TextualGroup.new(_("Relationships"), %i[hpc_queues hpc_nodes hpc_jobs custom_button_events])
  end

  def textual_group_status
    TextualGroup.new(_("Status"), textual_authentications(@record.authentication_for_summary) + %i[refresh_status refresh_date])
  end

  def textual_group_smart_management
    TextualTags.new(_("Smart Management"), %i[zone tags])
  end

  #
  # Items
  #
  def textual_name
    {:label => _("Name"), :value => @record.name}
  end

  def textual_type
    {:label => _('Type'), :value => @record.emstype_description}
  end

  def textual_hostname
    @record.hostname
  end

  def textual_port
    @record.port.present? ? {:label => _("API Port"), :value => @record.port} : nil
  end

  def textual_api_version
    @record.api_version.present? ? {:label => _("Scheduler Version"), :value => @record.api_version} : nil
  end

  def textual_hpc_queues
    textual_link(@record.try(:hpc_queues), :label => _('Queues'))
  end

  def textual_hpc_nodes
    textual_link(@record.try(:hpc_nodes), :label => _('Nodes'))
  end

  def textual_hpc_jobs
    textual_link(@record.try(:hpc_jobs), :label => _('Jobs'))
  end
end
