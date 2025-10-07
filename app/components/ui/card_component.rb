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
    base_classes = [ "bg-white rounded-lg border" ]

    # Variant styles
    case variant
    when :elevated
      base_classes << "shadow-lg"
    when :outlined
      base_classes << "border-gray-200"
    else
      base_classes << "shadow-sm border-gray-200"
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
    if hover
      base_classes << "transition-shadow duration-200 hover:shadow-lg"
    end

    merge_classes(base_classes.join(" "), custom_class)
  end

  def card_options
    opts = options.dup
    opts[:class] = card_classes
    opts
  end
end
