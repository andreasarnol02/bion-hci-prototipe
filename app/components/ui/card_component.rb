# frozen_string_literal: true

class Ui::CardComponent < ApplicationComponent
  def initialize(
    variant: :default,
    padding: :default,
    hover: false,
    class: nil,
    **options
  )
    @variant = variant
    @padding = padding
    @hover = hover
    @custom_class = binding.local_variable_get(:class)
    @options = options
  end

  private

  attr_reader :variant, :padding, :hover, :custom_class, :options

  def card_classes
    base_classes = [ "bg-white rounded-2xl border border-gray-100" ]

    # Variant styles
    case variant
    when :elevated
      base_classes << "shadow-xl"
    when :outlined
      base_classes << "border-gray-200 shadow-sm"
    when :interactive
      base_classes << "shadow-md hover:shadow-2xl hover:scale-105 cursor-pointer transition-all duration-300 ease-in-out"
    else
      base_classes << "shadow-md"
    end

    # Padding styles
    case padding
    when :none
      # No padding
    when :sm
      base_classes << "p-4"
    when :lg
      base_classes << "p-8"
    else
      base_classes << "p-6"
    end

    # Hover effects
    if hover && variant != :interactive
      base_classes << "transition-all duration-300 ease-in-out hover:shadow-xl hover:scale-105"
    end

    merge_classes(base_classes.join(" "), custom_class)
  end

  def card_options
    opts = options.dup
    opts[:class] = card_classes
    opts
  end
end
