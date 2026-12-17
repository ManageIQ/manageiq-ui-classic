class ApplicationHelper::Toolbar::HpcJobCenter < ApplicationHelper::Toolbar::Basic
  button_group('hpc_job_policy', [
                 select(
                   :hpc_job_policy_choice,
                   nil,
                   t = N_('Policy'),
                   t,
                   :items => [
                     button(
                       :hpc_job_tag,
                       'pficon pficon-edit fa-lg',
                       N_('Edit Tags for this HPC Job'),
                       N_('Edit Tags')
                     ),
                   ]
                 ),
               ])
end
