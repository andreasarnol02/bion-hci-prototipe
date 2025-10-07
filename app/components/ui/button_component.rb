# frozen_string_literal: true

class Ui::ButtonComponent < ApplicationComponent
  VARIANTS = {
    primary: "bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white border-transparent shadow-lg hover:shadow-xl hover:scale-105 active:scale-95",
    secondary: "bg-white hover:bg-gray-50 text-gray-900 border-gray-300 shadow-sm hover:shadow-md hover:border-gray-400",
    success: "bg-gradient-to-r from-green-600 to-green-700 hover:from-green-700 hover:to-green-800 text-white border-transparent shadow-lg hover:shadow-xl hover:scale-105 active:scale-95",
    danger: "bg-gradient-to-r from-red-600 to-red-700 hover:from-red-700 hover:to-red-800 text-white border-transparent shadow-lg hover:shadow-xl hover:scale-105 active:scale-95",
    warning: "bg-gradient-to-r from-yellow-500 to-yellow-600 hover:from-yellow-600 hover:to-yellow-700 text-gray-900 border-transparent shadow-lg hover:shadow-xl hover:scale-105 active:scale-95",
    ghost: "bg-transparent hover:bg-gray-100 text-gray-700 border-transparent hover:shadow-sm",
    link: "bg-transparent hover:underline text-blue-600 border-transparent p-0 h-auto hover:text-blue-700"
  }.freeze

  SIZES = {
    xs: "px-2.5 py-1.5 text-xs",
    sm: "px-3 py-2 text-sm",
    md: "px-4 py-2 text-sm",
    lg: "px-4 py-2 text-base",
    xl: "px-6 py-3 text-base"
  }.freeze

  def initialize(
    variant: :primary,
    size: :md,
    disabled: false,
    loading: false,
    full_width: false,
    href: nil,
    method: nil,
    confirm: nil,
    class: nil,
    **options
  )
    @variant = variant
    @size = size
    @disabled = disabled || loading
    @loading = loading
    @full_width = full_width
    @href = href
    @method = method
    @confirm = confirm
    @custom_class = binding.local_variable_get(:class)
    @options = options
  end

  private

  attr_reader :variant, :size, :disabled, :loading, :full_width, :href, :method, :confirm, :custom_class, :options

  def base_classes
    classes = [
      "inline-flex items-center justify-center font-medium rounded-lg",
      "border transition-all duration-200 ease-in-out",
      "focus:outline-none focus:ring-2 focus:ring-offset-2",
      "disabled:opacity-50 disabled:cursor-not-allowed disabled:transform-none"
    ]

    classes << "w-full" if full_width
    classes << VARIANTS[variant]
    classes << SIZES[size] unless variant == :link
    classes << "focus:ring-blue-500" if variant == :primary
    classes << "focus:ring-gray-500" if variant == :secondary
    classes << "focus:ring-green-500" if variant == :success
    classes << "focus:ring-red-500" if variant == :danger
    classes << "focus:ring-yellow-500" if variant == :warning

    merge_classes(classes.join(" "), custom_class)
  end

  def tag_name
    href ? :a : :button
  end

  def tag_options
    opts = options.dup

    if href
      opts[:href] = href
      opts[:data] ||= {}
      opts[:data][:method] = method if method
      opts[:data][:confirm] = confirm if confirm
      opts[:role] = "button" unless opts[:role]
    else
      opts[:type] ||= "button"
      opts[:disabled] = true if disabled
      opts[:data] ||= {}
      opts[:data][:confirm] = confirm if confirm
      opts[:'aria-disabled'] = "true" if disabled
    end

    # Add loading state accessibility
    if loading
      opts[:'aria-busy'] = "true"
      opts[:'aria-live'] = "polite"
    end

    opts[:class] = base_classes
    opts
  end
end
