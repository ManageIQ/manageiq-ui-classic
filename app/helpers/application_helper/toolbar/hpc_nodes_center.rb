class ApplicationHelper::Toolbar::HpcNodesCenter < ApplicationHelper::Toolbar::Basic
  button_group('hpc_node_policy', [
                 select(
                   :hpc_node_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :enabled => false,
                   :onwhen  => "1+",
                   :items   => [
                     button(
                       :hpc_node_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for the selected HPC Nodes'),
                       N_('Edit Tags'),
                       :url_parms    => "main_div",
                       :send_checked => true,
                       :enabled      => false,
                       :onwhen       => "1+"
                     ),
                   ]
                 ),
               ])
end
