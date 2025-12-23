module FlashMessages
  class FlashMessageComponent < ViewComponent::Base
    def initialize(key:, message:)
      @key = key
      @message = message
    end

    def icon
      case @key
      when 'error' then error_icon
      when 'alert' then warning_icon
      else
        notice_icon
      end
    end

    def alert_css_class
      case @key
      when 'error' then 'du-alert-error'
      when 'alert' then 'du-alert-warning'
      else
        'du-alert-success'
      end
    end

    def notice_icon
      <<-HTML
        <svg class="w-5 h-5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 20 20">
          <path d="M10 .5a9.5 9.5 0 1 0 9.5 9.5A9.51 9.51 0 0 0 10 .5Zm3.707 8.207-4 4a1 1 0 0 1-1.414 0l-2-2a1 1 0 0 1 1.414-1.414L9 10.586l3.293-3.293a1 1 0 0 1 1.414 1.414Z"/>
        </svg>
      HTML
    end

    def error_icon
      <<-HTML
        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-circle-slash"><circle cx="12" cy="12" r="10"/><line x1="9" x2="15" y1="15" y2="9"/></svg>
      HTML
    end

    def warning_icon
      <<-HTML
        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-circle-alert"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/></svg>
      HTML
    end
  end
end
