module Stejar
  class WebsiteGenerator < Rails::Generators::Base
    source_root File.expand_path("templates", __dir__)
    desc "Configures a new project based on the Eventya Boilerplate"

    def setup_project
      say "\n"
      say "========================================", :blue
      say "   Stejar Website Generator", :blue
      say "========================================", :blue
      say "\n"

      # 1. Project Slug
      project_slug = ask("Project slug (lowercase, no spaces, e.g. 'unitel'):")
      if project_slug.nil? || project_slug.empty?
        say "Project slug is required!", :red
        exit 1
      end
      project_slug = project_slug.downcase.gsub(/[^a-z0-9_]/, '_')

      # 2. Automated Names
      human_name = project_slug.split('_').map(&:capitalize).join(' ')
      camel_name = human_name.gsub(/\s+/, '')

      say "Human Name: #{human_name}", :cyan
      say "Module Name: Evt#{camel_name}", :cyan

      # 4. IPs & Domains
      prod_ip = ask("Production IP address [1.2.3.4]:")
      prod_ip = "1.2.3.4" if prod_ip.empty?

      staging_ip = ask("Staging IP address [5.6.7.8]:")
      staging_ip = "5.6.7.8" if staging_ip.empty?

      subdomain = ask("Subdomain (e.g. '#{project_slug}') [#{project_slug}]:")
      subdomain = project_slug if subdomain.empty?

      prod_domain = ask("Production Domain (e.g. '#{project_slug}.ro') [#{subdomain}.ro]:")
      prod_domain = "#{subdomain}.ro" if prod_domain.empty?

      db_port = ask("Production DB Port (e.g. 5434) [5434]:")
      db_port = "5434" if db_port.empty?

      ga_id = ask("Google Analytics ID (press enter to skip):")

      seo_title = ask("SEO Title [#{human_name}]:")
      seo_title = human_name if seo_title.empty?

      seo_description = ask("SEO Description [Official website for #{human_name}]:")
      seo_description = "Official website for #{human_name}" if seo_description.empty?

      master_key = ask("Rails Master Key (press enter to skip):")

      replacements = {
        'EvtBoilerplate' => "Evt#{camel_name}",
        'evt_boilerplate' => "evt_#{project_slug}",
        '[NAME_OF_THE_PROJECT]' => human_name,
        '[GOOGLE_ANALYTICS_ID]' => ga_id,
        '[SUBDOMAIN_OF_THE_PROJECT]' => subdomain,
        '[NAME_OF_PROJECT_FROM_KAMAL_DEPLOY]' => project_slug,
        '[HUMAN_NAME_OF_THE_PROJECT]' => human_name,
        '[NAME_OF_PROJECT]' => project_slug,
        '[DOCHETHUB_REPO_NAME]' => project_slug,
        '[IP_ADDRESS_OF_PRODUCTION_SERVER]' => prod_ip,
        '[SUBDOMAIN_RODUCTION_SERVER]' => subdomain,
        '[CLIENT_DOMAIN_PRODUCTION_SERVER]' => prod_domain,
        '[YOUR NEW PORT - incremented +1 from the last evt_project ex.5434]' => db_port,
        '[NAME_OF_DB]' => project_slug,
        '[IP_ADDRESS_OF_STAGING_SERVER]' => staging_ip,
        '[SUBDOMAIN_STAGING_SERVER]' => subdomain,
        '[NAME_OF_PRODUCTION_DB]' => project_slug,
        '[SEO TITLE]' => seo_title,
        '[SEO DESCRIPTION]' => seo_description,
        '[NUME_PROIECT]' => project_slug,
        '[NAME_OF_PROJECT]-staging' => "#{project_slug}-staging",
      }

      files_to_process = [
        'config/application.rb',
        'config/database.yml',
        'config/deploy.yml',
        'config/deploy.staging.yml',
        'config/initializers/stejar.rb',
        'db/kamal.sql',
        'SETUP.md',
        'app/views/pwa/manifest.json.erb',
        'README.md',
        'package.json',
        'db/seeds.rb'
      ]

      say "\nApplying replacements...", :blue

      files_to_process.each do |relative_path|
        path = Rails.root.join(relative_path)
        if File.exist?(path)
          gsub_file relative_path, /EvtBoilerplate|evt_boilerplate|\[NAME_OF_THE_PROJECT\]|\[GOOGLE_ANALYTICS_ID\]|\[SUBDOMAIN_OF_THE_PROJECT\]|\[NAME_OF_PROJECT_FROM_KAMAL_DEPLOY\]|\[HUMAN_NAME_OF_THE_PROJECT\]|\[NAME_OF_PROJECT\]|\[DOCHETHUB_REPO_NAME\]|\[IP_ADDRESS_OF_PRODUCTION_SERVER\]|\[SUBDOMAIN_RODUCTION_SERVER\]|\[CLIENT_DOMAIN_PRODUCTION_SERVER\]|\[YOUR NEW PORT - incremented \+1 from the last evt_project ex\.5434\]|\[NAME_OF_DB\]|\[IP_ADDRESS_OF_STAGING_SERVER\]|\[SUBDOMAIN_STAGING_SERVER\]|\[NAME_OF_PRODUCTION_DB\]|\[SEO TITLE\]|\[SEO DESCRIPTION\]|\[NUME_PROIECT\]|\[NAME_OF_PROJECT\]-staging/ do |match|
            replacements[match] || match
          end

          if relative_path == 'package.json'
            gsub_file 'package.json', /"name": "app"/, "\"name\": \"evt_#{project_slug}\""
          end
        else
          say "File not found: #{relative_path}", :yellow
        end
      end

      if master_key && !master_key.empty?
        create_file "config/master.key", master_key, force: true
      end

      say "\n[Package] Installing gems...", :blue
      # Using bundle_command to ensure it runs in the current environment
      run "bundle install"

      say "\n[Package] Installing node dependencies...", :blue
      run "yarn install"

      say "\n[Database] Preparing database...", :blue
      # rails_command is the standard way to run rails tasks in a generator
      rails_command "db:prepare"

      say "\n[Assets] Building assets...", :blue
      run "yarn build"

      say "\n"
      say "========================================", :green
      say "   Project Setup Complete!", :green
      say "========================================", :green
      say "The project is ready to go!", :green
      say "\nNext steps:"
      say "1. Check: config/master.key (if you skipped it during setup)"
      say "2. Run: foreman start (to start development)"
      say "3. Run: kamal setup (to deploy for the first time)"
      say "\nHappy coding!\n"
    end
  end
end
