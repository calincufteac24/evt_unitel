module Navbar
  class NavItemLink < ViewComponent::Base
    def initialize(nav_item:, css: {})
      @nav_item = nav_item
      @css = css
    end


    def link_class
      @css[:link_class] || 'text-gray-900 hover:underline'
    end

    def backg_class
      @css[:backg_class] || 'bg-primary'
    end
  end
end
