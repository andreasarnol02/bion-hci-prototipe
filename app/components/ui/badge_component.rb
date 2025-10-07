# frozen_string_literal: true

class Ui::BadgeComponent < ApplicationComponent
  VARIANTS = {
    default: "bg-gray-100 text-gray-800",
    primary: "bg-blue-100 text-blue-800",
    success: "bg-green-100 text-green-800",
    warning: "bg-yellow-100 text-yellow-800",
    danger: "bg-red-100 text-red-800",
    info: "bg-indigo-100 text-indigo-800",
    secondary: "bg-gray-100 text-gray-600"
  }.freeze

  SIZES = {
    sm: "px-2 py-1 text-xs",
    md: "px-2.5 py-0.5 text-xs",
    lg: "px-3 py-1 text-sm"
  }.freeze

  def initialize(
    variant: :default,
    size: :md,
    rounded: true,
    class: nil,
    **options
  )
    @variant = variant
    @size = size
    @rounded = rounded
    @custom_class = binding.local_variable_get(:class)
    @options = options
  end

  private

  attr_reader :variant, :size, :rounded, :custom_class, :options

  def badge_classes
    base_classes = [
      "inline-flex items-center font-semibold transition-all duration-200 ease-in-out",
      "hover:scale-105 hover:shadow-sm",
      VARIANTS[variant],
      SIZES[size]
    ]

    base_classes << (rounded ? "rounded-full" : "rounded-lg")

    merge_classes(base_classes.join(" "), custom_class)
  end

  def badge_options
    opts = options.dup
    opts[:class] = badge_classes
    opts
  end
end
