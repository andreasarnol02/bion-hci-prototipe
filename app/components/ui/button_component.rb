# frozen_string_literal: true

class Ui::ButtonComponent < ApplicationComponent
  VARIANTS = {
    primary: "bg-blue-600 hover:bg-blue-700 text-white border-transparent",
    secondary: "bg-white hover:bg-gray-50 text-gray-900 border-gray-300",
    success: "bg-green-600 hover:bg-green-700 text-white border-transparent",
    danger: "bg-red-600 hover:bg-red-700 text-white border-transparent",
    warning: "bg-yellow-600 hover:bg-yellow-700 text-white border-transparent",
    ghost: "bg-transparent hover:bg-gray-100 text-gray-700 border-transparent",
    link: "bg-transparent hover:underline text-blue-600 border-transparent p-0 h-auto"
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
      "inline-flex items-center justify-center font-medium rounded-md",
      "border transition-colors duration-200 ease-in-out",
      "focus:outline-none focus:ring-2 focus:ring-offset-2",
      "disabled:opacity-50 disabled:cursor-not-allowed"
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
