class Admin::BaseController < ApplicationController
  before_action :authenticate_admin_user!
  before_action :ensure_active_admin!

  layout "admin"

  protected

  def ensure_active_admin!
    unless current_admin_user&.active?
      flash[:alert] = t("admin.account_inactive", default: "Your admin account is inactive. Please contact a super admin.")
      sign_out current_admin_user
      redirect_to new_admin_user_session_path
    end
  end

  def authorize_super_admin!
    unless current_admin_user&.super_admin?
      flash[:alert] = t("admin.super_admin_required", default: "Super admin privileges required.")
      redirect_to admin_root_path
    end
  end

  def authorize_user_management!
    unless current_admin_user&.can_manage_users?
      flash[:alert] = t("admin.insufficient_privileges", default: "Insufficient privileges.")
      redirect_to admin_root_path
    end
  end
end
