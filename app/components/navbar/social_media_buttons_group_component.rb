module Navbar
  class SocialMediaButtonsGroupComponent < ViewComponent::Base
    def initialize(keys_and_links)
      @keys_and_links = keys_and_links
    end
  end
end
