module Navbar
  class SearchButtonComponent < ViewComponent::Base
    def initialize(css: {})
      @css = css
    end

    def link_class
      @css[:link_class] || 'text-gray-500 hover:text-gray-900'
    end
  end
end
