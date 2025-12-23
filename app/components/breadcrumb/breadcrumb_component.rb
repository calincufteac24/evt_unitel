module Breadcrumb
  class BreadcrumbComponent < ViewComponent::Base
    def initialize(page:)
      @page = page
    end

    def breadcrumb_trail
      build_trail(@page)
    end

    private

    def build_trail(page, trail = [])
      return trail.unshift(page) unless page.parent_id.present?

      build_trail(page.parent, trail.unshift(page))
    end
  end
end
