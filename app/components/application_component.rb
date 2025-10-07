# frozen_string_literal: true

class ApplicationComponent < ViewComponent::Base
  # Base component class for all design system components

  private

  def merge_classes(*class_lists)
    class_lists.compact.join(" ").strip
  end

  def variant_classes(base_classes, variant, variants_map)
    variant_class = variants_map[variant] || variants_map[:default] || ""
    merge_classes(base_classes, variant_class)
  end
end
