module Navbar
  class NavbarComponent < ViewComponent::Base
    def initialize(logo_url: nil, css: {}, lang_selector: false, render_social_media_buttons_group: {})
      @logo_url       = logo_url
      @lang_selector  = lang_selector
      @css            = css
      @render_social_media_buttons_group = render_social_media_buttons_group
    end

    def render?
      main_app_menu.present?
    end

    def backg_class
      @css[:backg_class] || 'text-white'
    end

    def link_class
      @css[:link_class] || 'text-gray-900'
    end

    def logo_present?
      @logo_url.present?
    end

    def render_mobile_navigation
      content_tag(:div, class: "du-navbar-start lg:hidden") do
        content_tag(:div, class: "du-dropdown") do
          button_tag(
            type: "button",
            tabindex: 0,
            role: "button",
            class: "du-btn flex items-center bg-inherit border-0 outline-none shadow-none text-2xl font-light #{link_class}"
          ) do
            content_tag(:i, "", class: "icon-menu")
          end +

          content_tag(:ul, tabindex: 0, class: "du-menu du-dropdown-content absolute w-screen shadow top-10 left-0 #{backg_class}") do
            nav_items_html
          end
        end

      end
    end

    def render_desktop_navigation
      if logo_present?
        content_tag(:div, class: "du-navbar-start hidden lg:flex") do
          @logo_url
        end +

        content_tag(:div, class: "du-navbar-center hidden lg:flex gap-5") do
          nav_items_html
        end
      else
        content_tag(:div, class: "du-navbar-start hidden lg:flex gap-8") do
          nav_items_html
        end
      end
    end

    private

    def nav_items_html
      main_app_menu.map do |nav_item|
        render Navbar::NavItemLink.new(nav_item: nav_item, css: { link_class: link_class, backg_class: backg_class })
      end.join.html_safe
    end

    def main_app_menu
      helpers.navigation_menu_root_items(menu_dev_key: :main_menu)
    end
  end
end