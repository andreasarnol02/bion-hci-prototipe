class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Include Pagy backend
  include Pagy::Backend

  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_locale

  # Public actions
  def set_language
    if params[:locale] && I18n.available_locales.include?(params[:locale].to_sym)
      session[:locale] = params[:locale]

      if user_signed_in?
        current_user.update(preferred_language: params[:locale])
      end

      flash[:notice] = t("language.changed")
    end

    redirect_back(fallback_location: root_path)
  end

  protected

  def logged_in?
    user_signed_in?
  end
  helper_method :logged_in?

  def set_locale
    if params[:locale] && I18n.available_locales.include?(params[:locale].to_sym)
      session[:locale] = params[:locale]
    end

    I18n.locale = session[:locale] || current_user&.preferred_language ||
                  extract_locale_from_accept_language_header || I18n.default_locale
  end

  private

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :phone, :preferred_language ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :phone, :preferred_language ])
  end

  def extract_locale_from_accept_language_header
    return nil unless request.env["HTTP_ACCEPT_LANGUAGE"]

    request.env["HTTP_ACCEPT_LANGUAGE"].scan(/^[a-z]{2}/).first&.to_sym
  end
end
