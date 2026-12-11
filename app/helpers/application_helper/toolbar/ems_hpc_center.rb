class ApplicationHelper::Toolbar::EmsHpcCenter < ApplicationHelper::Toolbar::Basic
  button_group('ems_hpc_vmdb', [
                 button(
                   :refresh_server_summary,
                   'fa fa-refresh fa-lg',
                   N_('Refresh this page'),
                   nil),
                 select(
                   :ems_hpc_vmdb_choice,
                   nil,
                   t = N_('Configuration'),
                   t,
                   :items => [
                     button(
                       :ems_hpc_refresh,
                       'fa fa-refresh fa-lg',
                       N_('Refresh relationships and power states for all items related to this HPC Provider'),
                       N_('Refresh Relationships and Power States'),
                       :confirm => N_("Refresh relationships and power states for all items related to this HPC Provider?")),
                     separator,
                     button(
                       :ems_hpc_edit,
                       'pficon pficon-edit fa-lg',
                       t = N_('Edit this HPC Provider'),
                       t
                     ),
                     button(
                       :ems_hpc_delete,
                       'pficon pficon-delete fa-lg',
                       t = N_('Remove this HPC Provider from Inventory'),
                       t,
                       :url_parms => "&refresh=y",
                       :confirm   => N_("Warning: This HPC Provider and ALL of its components will be permanently removed!")),
                   ]
                 ),
               ])
  button_group('ems_hpc_policy', [
                 select(
                   :ems_hpc_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :items => [
                     button(
                       :ems_hpc_protect,
                       'pficon pficon-edit fa-lg',
                       N_('Manage Policies for this HPC Provider'),
                       N_('Manage Policies')),
                     button(
                       :ems_hpc_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for this HPC Provider'),
                       N_('Edit Tags')),
                   ]
                 ),
               ])
  button_group('ems_hpc_authentication', [
                 select(
                   :ems_hpc_authentication_choice,
                   nil,
                   t = N_('Authentication'),
                   t,
                   :items => [
                     button(
                       :ems_hpc_recheck_auth_status,
                       'fa fa-search fa-lg',
                       N_('Re-check Authentication Status for this HPC Provider'),
                       N_('Re-check Authentication Status')),
                   ]
                 ),
               ])
end
