class ApplicationHelper::Toolbar::HpcQueueCenter < ApplicationHelper::Toolbar::Basic
  button_group('hpc_queue_policy', [
                 select(
                   :hpc_queue_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :items => [
                     button(
                       :hpc_queue_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for this HPC Queue'),
                       N_('Edit Tags')
                     ),
                   ]
                 ),
               ])
end
