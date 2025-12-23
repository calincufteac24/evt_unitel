Stejar::Config.instance.update!(default_locale: :ro, locales: %w[ro])

Stejar::User.where(email: 'publisher@eventya.net').first_or_create!(
  password: '!@#Parola321',
  password_confirmation: '!@#Parola321',
  name: 'Website Admin',
  role: :developer,
  status: :active,
  job_title: "Owner",
  activated_at: Time.current
)

puts "User publisher@eventya.net created \u2713".colorize(:green)

# Create Home page
homepage = Stejar::Cms::Page.where(homepage: true).first_or_initialize
homepage.update!(title: 'Acasă')
homepage.translation_object_for(:ro).update!(slug: "/", title: 'Acasă')
homepage.status.published!

if homepage.blocks.empty?
  block = homepage.blocks.create!
  element = block.elements.build(
    view_component_klass: "Stejar::Cms::Website::HtmlTagElements::Heading1"
  )
  element.contents.build(
    field_key: :content,
    content_type: :text,
    page_id: homepage.id,
    translations_attributes: [
      {
        locale: :ro,
        description: "Evt [NAME_OF_THE_PROJECT]",
      }
    ]
  )
  element.save!
end

puts "Homepage created with default heading \u2713".colorize(:green)