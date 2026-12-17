module EmsHpcHelper
  include TextualSummary

  def edit_redirect_path(lastaction, ems)
    lastaction == 'show_list' ? ems_hpcs_path : ems_hpcs_path(ems)
  end
end
