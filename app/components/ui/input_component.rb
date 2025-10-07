# frozen_string_literal: true

class Ui::InputComponent < ApplicationComponent
  def initialize(
    type: :text,
    label: nil,
    placeholder: nil,
    value: nil,
    name: nil,
    id: nil,
    required: false,
    disabled: false,
    readonly: false,
    error: nil,
    help_text: nil,
    size: :md,
    class: nil,
    **options
  )
    @type = type
    @label = label
    @placeholder = placeholder
    @value = value
    @name = name
    @id = id || name
    @required = required
    @disabled = disabled
    @readonly = readonly
    @error = error
    @help_text = help_text
    @size = size
    @custom_class = binding.local_variable_get(:class)
    @options = options
  end

  private

  attr_reader :type, :label, :placeholder, :value, :name, :id, :required, :disabled, :readonly, :error, :help_text, :size, :custom_class, :options

  def input_classes
    base_classes = [
      "block w-full rounded-xl border-gray-300 shadow-sm",
      "focus:border-blue-500 focus:ring-blue-500 focus:ring-2 focus:ring-offset-2",
      "disabled:bg-gray-50 disabled:text-gray-500 disabled:cursor-not-allowed",
      "placeholder-gray-400 transition-all duration-200 ease-in-out",
      "hover:border-gray-400 focus:shadow-lg"
    ]

    base_classes << case size
    when :sm then "px-3 py-1.5 text-sm"
    when :lg then "px-4 py-3 text-base"
    else "px-3 py-2 text-sm"
    end

    if error
      base_classes << "border-red-300 text-red-900 placeholder-red-300 focus:border-red-500 focus:ring-red-500"
    end

    merge_classes(base_classes.join(" "), custom_class)
  end

  def label_classes
    classes = [ "block text-sm font-medium text-gray-700" ]
    classes << "text-red-700" if error
    classes.join(" ")
  end

  def input_options
    opts = options.dup
    opts[:type] = type
    opts[:class] = input_classes
    opts[:placeholder] = placeholder if placeholder
    opts[:value] = value if value
    opts[:name] = name if name
    opts[:id] = id if id
    opts[:required] = true if required
    opts[:disabled] = true if disabled
    opts[:readonly] = true if readonly

    # Enhanced accessibility
    opts[:'aria-invalid'] = error ? "true" : "false"
    opts[:'aria-required'] = "true" if required

    # Describe relationships
    describedby_ids = []
    describedby_ids << "#{id}-error" if error && id
    describedby_ids << "#{id}-help" if help_text && id
    opts[:'aria-describedby'] = describedby_ids.join(" ") if describedby_ids.any?

    opts
  end

  def has_label?
    label.present?
  end

  def has_error?
    error.present?
  end

  def has_help_text?
    help_text.present?
  end
end
