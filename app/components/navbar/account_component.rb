module Navbar
  class AccountComponent < ViewComponent::Base
    def initialize(css: {})
      @css = css
    end

    def link_class
      @css[:link_class] || 'text-gray-900 hover:text-gray-900'
    end

    def backg_class
      @css[:backg_class] || 'bg-primary'
    end
  end
end
