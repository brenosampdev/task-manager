# frozen_string_literal: true

module HeroiconHelper
  include Heroicon::Engine.helpers

  def icon(name, variant: :outline, css_class: "size-4")
    heroicon(name, variant: variant, options: { class: css_class })
  end
end