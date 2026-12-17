class ApplicationHelper::Toolbar::HpcQueuesCenter < ApplicationHelper::Toolbar::Basic
  button_group('hpc_queue_policy', [
                 select(
                   :hpc_queue_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :enabled => false,
                   :onwhen  => "1+",
                   :items   => [
                     button(
                       :hpc_queue_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for the selected HPC Queues'),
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
