class ApplicationHelper::Toolbar::EmsHpcsCenter < ApplicationHelper::Toolbar::Basic
  button_group('ems_hpc_vmdb', [
                 select(
                   :ems_hpc_vmdb_choice,
                   nil,
                   t = N_('Configuration'),
                   t,
                   :items => [
                     button(
                       :ems_hpc_refresh,
                       'fa fa-refresh fa-lg',
                       N_('Refresh relationships and power states for all items related to the selected HPC Providers'),
                       N_('Refresh Relationships and Power States'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :confirm      => N_("Refresh relationships and power states for all items related to the selected HPC Providers?"),
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                     separator,
                     button(
                       :ems_hpc_new,
                       'pficon pficon-add-circle-o fa-lg',
                       t = N_('Add a New HPC Provider'),
                       t,
                       :url => "/new"
                     ),
                     button(
                       :ems_hpc_edit,
                       'pficon pficon-edit fa-lg',
                       N_('Select a single HPC Provider to edit'),
                       N_('Edit Selected HPC Provider'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :enabled      => false,
                       :onwhen       => "1"
                     ),
                     button(
                       :ems_hpc_delete,
                       'pficon pficon-delete fa-lg',
                       N_('Remove selected HPC Providers from Inventory'),
                       N_('Remove HPC Providers from Inventory'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :confirm      => N_("Warning: The selected HPC Providers and ALL of their components will be permanently removed!"),
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                   ]
                 ),
               ])
  button_group('ems_hpc_policy', [
                 select(
                   :ems_hpc_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :enabled => false,
                   :onwhen  => "1+",
                   :items   => [
                     button(
                       :ems_hpc_protect,
                       'pficon pficon-edit fa-lg',
                       N_('Manage Policies for the selected HPC Providers'),
                       N_('Manage Policies'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                     button(
                       :ems_hpc_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for the selected HPC Providers'),
                       N_('Edit Tags'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                   ]
                 ),
               ])
  button_group('ems_hpc_authentication', [
                 select(
                   :ems_hpc_authentication_choice,
                   nil,
                   t = N_('Authentication'),
                   t,
                   :enabled => false,
                   :onwhen  => "1+",
                   :items   => [
                     button(
                       :ems_hpc_recheck_auth_status,
                       'fa fa-search fa-lg',
                       N_('Re-check Authentication Status for the selected HPC Provider'),
                       N_('Re-check Authentication Status'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                   ]
                 ),
               ])
end
