namespace :dev do
  desc "Export all development data to YAML files"
  task export_data: :environment do
    puts "📤 Starting evt_video_agerpres data export..."
    
    # Export Stejar CMS data
    Rake::Task['stejar:dev:export_all'].invoke
    
    puts "✅ All evt_video_agerpres data exported successfully!"
  end

  desc "Import all development data from YAML files"
  task setup: :environment do
    puts "📥 Starting evt_video_agerpres data import..."
    
    # Import Stejar CMS data first
    Rake::Task['stejar:dev:import_all'].invoke
    
    puts "✅ All evt_video_agerpres data imported successfully!"

    developer = Stejar::User.where(email: 'publisher@eventya.net').first
    puts "  - Developer user: #{developer.email} / password123" if developer
  end

  desc "Show evt_video_agerpres development environment status"
  task status: :environment do
    puts "📊 evt_video_agerpres Development Environment Status"
    puts "=" * 50
    
    # Show Stejar CMS status first
    Rake::Task['stejar:cms:dev:status'].invoke
    
    puts ""
    puts "=" * 50
    puts "Project-specific Status:"
    puts "Users by role:"
    Stejar::User.group(:role).count.each do |role, count|
      puts "  #{role.humanize}: #{count}"
    end
    puts ""
    puts "Accounts by type:"
    AgpStejar::Account.group(:client_type).count.each do |type, count|
      puts "  #{type.humanize}: #{count}"
    end
    puts ""
    puts "Active contracts: #{AgpStejar::Contract.active.count}"
    puts "Total downloads: #{AgpStejar::Download.count}"
    puts ""
    puts "Database connections:"
    puts "  Primary: #{ActiveRecord::Base.connection.current_database}"
    puts "  Queue: #{ActiveRecord::Base.connected_to(role: :queue) { ActiveRecord::Base.connection.current_database } rescue 'N/A'}"
    puts "  Cache: #{ActiveRecord::Base.connected_to(role: :cache) { ActiveRecord::Base.connection.current_database } rescue 'N/A'}"
  end
end