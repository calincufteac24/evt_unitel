bugsnag_api_key = Rails.application.credentials.dig(:bugsnag, :api_key)

Stejar.setup do |config|
  ## Layouts
  # Layouts are used to render the page
  # default layout is 'application'. Overwrite it if needed
  # config.layouts = %w[admin_application]
  # Add additional layouts if needed
  # config.layouts += %w[secondary_layout full_width_application ...]

  ## View Paths
  # View paths are used to render the page
  # Default view path is 'website'. Overwrite it if needed
  # All the views inside the app/views/website will be used as options inside the CMS
  # config.view_paths = %w[admin]

  # Add additional view paths if needed
  # config.view_paths += %w[website admin ...]
  config.website_name = '[NAME_OF_THE_PROJECT]'
  config.website_ga_id = '[GOOGLE_ANALYTICS_ID]'
  config.website_url = 'https://[SUBDOMAIN_OF_THE_PROJECT].eventya.net'
  config.support_email = 'support@[SUBDOMAIN_OF_THE_PROJECT].eventya.net'

  # config.root_controller = 'ApplicationController'

  # Specifies the path where the custom elements used by Stejar are stored
  # config.elements_path = ['app/components/elements']

  config.bugsnag = {
    api_key: bugsnag_api_key
  }

  config.elements_path = ['app/components']

  config.extensions =
  {
    cms: { label: 'CMS', url: ->(context) { context.cms_root_path }, icon: 'globe', access: [:developer, :admin, :editor] },
  }

  if Rails.env.production?
    config.meilisearch_config = {
      url:     "http://[NAME_OF_PROJECT_FROM_KAMAL_DEPLOY]-meilisearch:7700",
      api_key: ENV['MEILI_MASTER_KEY'],
      index:   {
        pages:         "[HUMAN_NAME_OF_THE_PROJECT]-Pages",
        website_pages: "[HUMAN_NAME_OF_THE_PROJECT]-PagesWebsite"
      }
    }
  end
end

if bugsnag_api_key.present?
  Bugsnag.configure do |config|
    config.api_key = bugsnag_api_key
    config.enabled_release_stages = ['production']
    config.discard_classes << 'ActionController::RoutingError'
  end
end