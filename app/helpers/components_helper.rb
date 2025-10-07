# frozen_string_literal: true

module ComponentsHelper
  # UI Components shortcuts
  def ui_button(**options, &block)
    render Ui::ButtonComponent.new(**options), &block
  end

  def ui_input(**options)
    render Ui::InputComponent.new(**options)
  end

  def ui_card(**options, &block)
    render Ui::CardComponent.new(**options), &block
  end

  def ui_badge(**options, &block)
    render Ui::BadgeComponent.new(**options), &block
  end

  def ui_alert(**options, &block)
    render Ui::AlertComponent.new(**options), &block
  end

  # App-specific components
  def restaurant_card(restaurant, **options)
    render RestaurantCardComponent.new(restaurant: restaurant, **options)
  end

  # Flash message helper using design system
  def flash_alerts
    flash.map do |type, message|
      variant = case type.to_s
      when "notice", "success" then :success
      when "alert", "error" then :danger
      when "warning" then :warning
      else :info
      end

      ui_alert(variant: variant, dismissible: true) { message }
    end.join.html_safe
  end
end
