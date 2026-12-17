class ApplicationHelper::Toolbar::HpcNodeCenter < ApplicationHelper::Toolbar::Basic
  button_group('hpc_node_policy', [
                 select(
                   :hpc_node_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :items => [
                     button(
                       :hpc_node_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for this HPC Node'),
                       N_('Edit Tags')
                     ),
                   ]
                 ),
               ])
end
