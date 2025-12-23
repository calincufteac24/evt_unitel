module ApplicationHelper
  def flash_messages
    allowed_keys = %w[notice alert success error]
    capture do
      content_tag(:div, id: 'flash-messages') do
        flash.each do |key, message|
          next unless allowed_keys.include?(key)

          concat render(FlashMessages::FlashMessageComponent.new(key: key, message: message))
        end
      end
    end
  end

  def turbo_flash_messages
    capture do
      flash.each do |key, message|
        concat turbo_stream.append('flash-messages') { render(FlashMessages::FlashMessageComponent.new(key: key, message: message)) }
      end
    end
  end

  def print_with_missing(text:, missing: 'missing')
    return text if text.present?

    content_tag(:span, "( #{missing} )", class: 'text-sm text-slate-400 italic')
  end

  def app_title
    content_for(:title) || "NUME_PROIECT"
  end
end
