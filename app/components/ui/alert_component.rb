# frozen_string_literal: true

class Ui::AlertComponent < ApplicationComponent
  VARIANTS = {
    info: {
      container: "bg-blue-50 border-blue-200",
      icon: "text-blue-400",
      title: "text-blue-800",
      description: "text-blue-700",
      icon_path: "M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"
    },
    success: {
      container: "bg-green-50 border-green-200",
      icon: "text-green-400",
      title: "text-green-800",
      description: "text-green-700",
      icon_path: "M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"
    },
    warning: {
      container: "bg-yellow-50 border-yellow-200",
      icon: "text-yellow-400",
      title: "text-yellow-800",
      description: "text-yellow-700",
      icon_path: "M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16c-.77.833.192 2.5 1.732 2.5z"
    },
    danger: {
      container: "bg-red-50 border-red-200",
      icon: "text-red-400",
      title: "text-red-800",
      description: "text-red-700",
      icon_path: "M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"
    }
  }.freeze

  def initialize(
    variant: :info,
    title: nil,
    dismissible: false,
    class: nil,
    **options
  )
    @variant = variant
    @title = title
    @dismissible = dismissible
    @custom_class = binding.local_variable_get(:class)
    @options = options
  end

  private

  attr_reader :variant, :title, :dismissible, :custom_class, :options

  def variant_config
    VARIANTS[variant]
  end

  def container_classes
    base_classes = [
      "rounded-md border p-4",
      variant_config[:container]
    ]

    merge_classes(base_classes.join(" "), custom_class)
  end

  def icon_classes
    "h-5 w-5 #{variant_config[:icon]}"
  end

  def title_classes
    "text-sm font-medium #{variant_config[:title]}"
  end

  def description_classes
    "text-sm #{variant_config[:description]} #{title ? 'mt-1' : ''}"
  end

  def has_title?
    title.present?
  end

  def container_options
    opts = options.dup
    opts[:class] = container_classes
    opts[:role] = "alert"

    # Add Stimulus controller for dismissible alerts
    if dismissible
      opts[:data] ||= {}
      opts[:data][:controller] = "flash"
      opts[:data][:flash_dismissible_value] = dismissible
      opts[:data][:flash_auto_dismiss_value] = 5000
    end

    opts
  end
end
