# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_03_07_073221) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "hstore"
  enable_extension "pg_catalog.plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "brad_agent_role", ["agent", "admin", "dispatcher"]
  create_enum "brad_comment_type", ["customer", "agent"]
  create_enum "brad_ticket_priority", ["low", "medium", "high", "critical"]
  create_enum "brad_ticket_status", ["draft", "open", "in_progress", "pending", "resolved", "closed"]

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "audits", force: :cascade do |t|
    t.integer "auditable_id"
    t.string "auditable_type"
    t.integer "associated_id"
    t.string "associated_type"
    t.integer "user_id"
    t.string "user_type"
    t.string "username"
    t.string "action"
    t.jsonb "audited_changes"
    t.integer "version", default: 0
    t.string "comment"
    t.string "remote_address"
    t.string "request_uuid"
    t.datetime "created_at"
    t.index ["associated_type", "associated_id"], name: "associated_index"
    t.index ["auditable_type", "auditable_id", "version"], name: "auditable_index"
    t.index ["created_at"], name: "index_audits_on_created_at"
    t.index ["request_uuid"], name: "index_audits_on_request_uuid"
    t.index ["user_id", "user_type"], name: "user_index"
  end

  create_table "brad_agents", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.enum "role", default: "agent", enum_type: "brad_agent_role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_brad_agents_on_user_id", unique: true
  end

  create_table "brad_comments", force: :cascade do |t|
    t.text "body"
    t.bigint "ticket_id", null: false
    t.bigint "user_id"
    t.boolean "internal", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "replied_to"
    t.enum "creator_type", default: "agent", null: false, enum_type: "brad_comment_type"
    t.index ["ticket_id"], name: "index_brad_comments_on_ticket_id"
    t.index ["user_id"], name: "index_brad_comments_on_user_id"
  end

  create_table "brad_customers", force: :cascade do |t|
    t.bigint "user_id"
    t.string "first_name"
    t.string "last_name"
    t.string "email"
    t.string "phone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_brad_customers_on_email", unique: true
    t.index ["user_id"], name: "index_brad_customers_on_user_id"
  end

  create_table "brad_department_agents", force: :cascade do |t|
    t.bigint "department_id"
    t.bigint "agent_id"
    t.index ["agent_id"], name: "index_brad_department_agents_on_agent_id"
    t.index ["department_id", "agent_id"], name: "index_brad_department_agents_on_department_id_and_agent_id", unique: true
    t.index ["department_id"], name: "index_brad_department_agents_on_department_id"
  end

  create_table "brad_departments", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.integer "department_agents_count", default: 0
    t.integer "position", default: 0
    t.text "svg"
    t.boolean "inbox", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "creator_id"
    t.index ["creator_id"], name: "index_brad_departments_on_creator_id"
  end

  create_table "brad_faq_answers", force: :cascade do |t|
    t.text "description"
    t.bigint "faq_question_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["faq_question_id"], name: "index_brad_faq_answers_on_faq_question_id"
  end

  create_table "brad_faq_questions", force: :cascade do |t|
    t.text "description"
    t.bigint "faq_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["faq_id"], name: "index_brad_faq_questions_on_faq_id"
  end

  create_table "brad_faqs", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "brad_form_field_options", force: :cascade do |t|
    t.bigint "form_field_id", null: false
    t.string "label"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["form_field_id"], name: "index_brad_form_field_options_on_form_field_id"
  end

  create_table "brad_form_fields", force: :cascade do |t|
    t.bigint "form_id"
    t.string "label"
    t.text "description"
    t.string "field_type"
    t.string "validations", default: [], array: true
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["form_id"], name: "index_brad_form_fields_on_form_id"
  end

  create_table "brad_forms", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.hstore "feature_keys", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.bigint "creator_id"
    t.index ["creator_id"], name: "index_brad_forms_on_creator_id"
  end

  create_table "brad_slas", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.interval "response_time"
    t.interval "resolution_time"
    t.enum "applies_to_priority", enum_type: "brad_ticket_priority"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_brad_slas_on_name", unique: true
  end

  create_table "brad_ticket_categories", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_brad_ticket_categories_on_name", unique: true
  end

  create_table "brad_ticket_values", force: :cascade do |t|
    t.bigint "ticket_id", null: false
    t.bigint "form_field_id", null: false
    t.string "value_string"
    t.text "value_text"
    t.datetime "value_datetime"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["form_field_id"], name: "index_brad_ticket_values_on_form_field_id"
    t.index ["ticket_id"], name: "index_brad_ticket_values_on_ticket_id"
  end

  create_table "brad_tickets", force: :cascade do |t|
    t.enum "status", default: "open", enum_type: "brad_ticket_status"
    t.enum "priority", default: "medium", enum_type: "brad_ticket_priority"
    t.bigint "category_id"
    t.bigint "assigned_agent_id"
    t.bigint "sla_id"
    t.interval "resolution_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "form_id", null: false
    t.bigint "customer_id"
    t.string "validation_code", limit: 6
    t.datetime "validated_at"
    t.string "source", default: "web"
    t.bigint "department_id"
    t.index ["assigned_agent_id"], name: "index_brad_tickets_on_assigned_agent_id"
    t.index ["category_id"], name: "index_brad_tickets_on_category_id"
    t.index ["customer_id"], name: "index_brad_tickets_on_customer_id"
    t.index ["department_id"], name: "index_brad_tickets_on_department_id"
    t.index ["form_id"], name: "index_brad_tickets_on_form_id"
    t.index ["sla_id"], name: "index_brad_tickets_on_sla_id"
  end

  create_table "list_items", force: :cascade do |t|
    t.bigint "list_id", null: false
    t.bigint "page_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["list_id"], name: "index_list_items_on_list_id"
    t.index ["page_id"], name: "index_list_items_on_page_id"
  end

  create_table "lists", force: :cascade do |t|
    t.string "name"
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_lists_on_user_id"
  end

  create_table "noticed_events", force: :cascade do |t|
    t.string "type"
    t.string "record_type"
    t.bigint "record_id"
    t.jsonb "params"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "notifications_count"
    t.index ["record_type", "record_id"], name: "index_noticed_events_on_record"
  end

  create_table "noticed_notifications", force: :cascade do |t|
    t.string "type"
    t.bigint "event_id", null: false
    t.string "recipient_type", null: false
    t.bigint "recipient_id", null: false
    t.datetime "read_at", precision: nil
    t.datetime "seen_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_noticed_notifications_on_event_id"
    t.index ["recipient_type", "recipient_id"], name: "index_noticed_notifications_on_recipient"
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "stejar_assets", force: :cascade do |t|
    t.bigint "folder_id"
    t.string "title", null: false
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["folder_id"], name: "index_stejar_assets_on_folder_id"
  end

  create_table "stejar_blocks", force: :cascade do |t|
    t.string "title"
    t.bigint "page_id"
    t.bigint "parent_id"
    t.integer "position", default: 0
    t.hstore "html_attributes", default: {}
    t.integer "children_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "elements_count", default: 0
    t.index ["page_id"], name: "index_stejar_blocks_on_page_id"
    t.index ["parent_id"], name: "index_stejar_blocks_on_parent_id"
  end

  create_table "stejar_categories", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.string "reference_class_name", default: "Stejar::Collection"
    t.bigint "parent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "children_count", default: 0
    t.index ["parent_id"], name: "index_stejar_categories_on_parent_id"
  end

  create_table "stejar_category_items", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.string "categoryable_type", null: false
    t.bigint "categoryable_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_stejar_category_items_on_category_id"
    t.index ["categoryable_type", "categoryable_id"], name: "index_stejar_category_items_on_categoryable"
  end

  create_table "stejar_collections", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "pages_count", default: 0
    t.string "template_klass"
  end

  create_table "stejar_configs", force: :cascade do |t|
    t.string "default_locale", default: "en"
    t.string "locales", default: ["en"], array: true
    t.string "timezone", default: "UTC"
    t.string "status"
  end

  create_table "stejar_content_folders", force: :cascade do |t|
    t.bigint "folder_id", null: false
    t.bigint "content_id"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "field_value_id"
    t.index ["content_id"], name: "index_stejar_content_folders_on_content_id"
    t.index ["field_value_id"], name: "index_stejar_content_folders_on_field_value_id"
    t.index ["folder_id"], name: "index_stejar_content_folders_on_folder_id"
  end

  create_table "stejar_contents", force: :cascade do |t|
    t.bigint "page_id", null: false
    t.bigint "element_id", null: false
    t.string "field_key"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "value_string", limit: 255
    t.datetime "value_datetime"
    t.integer "value_integer"
    t.boolean "value_boolean"
    t.point "value_gps"
    t.bigint "asset_id"
    t.index ["asset_id"], name: "index_stejar_contents_on_asset_id"
    t.index ["element_id"], name: "index_stejar_contents_on_element_id"
    t.index ["page_id"], name: "index_stejar_contents_on_page_id"
  end

  create_table "stejar_counters", force: :cascade do |t|
    t.string "counterable_type", null: false
    t.bigint "counterable_id", null: false
    t.integer "value", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["counterable_type", "counterable_id"], name: "index_stejar_counters_on_counterable", unique: true
  end

  create_table "stejar_data_imports", force: :cascade do |t|
    t.string "data_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stejar_dev_settings", force: :cascade do |t|
    t.string "devkey"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stejar_elements", force: :cascade do |t|
    t.bigint "block_id"
    t.integer "position", default: 0
    t.hstore "html_attributes", default: {}
    t.string "view_component_klass"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["block_id"], name: "index_stejar_elements_on_block_id"
  end

  create_table "stejar_field_values", force: :cascade do |t|
    t.bigint "page_id", null: false
    t.bigint "field_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "content_type"
    t.string "value_string", limit: 255
    t.datetime "value_datetime"
    t.integer "value_integer"
    t.boolean "value_boolean"
    t.point "value_gps"
    t.bigint "asset_id"
    t.index ["asset_id"], name: "index_stejar_field_values_on_asset_id"
    t.index ["field_id"], name: "index_stejar_field_values_on_field_id"
    t.index ["page_id"], name: "index_stejar_field_values_on_page_id"
  end

  create_table "stejar_fields", force: :cascade do |t|
    t.string "title"
    t.bigint "collection_id"
    t.string "dev_key"
    t.string "field_type"
    t.hstore "field_validations", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["collection_id"], name: "index_stejar_fields_on_collection_id"
  end

  create_table "stejar_folders", force: :cascade do |t|
    t.string "folderable_type"
    t.bigint "folderable_id"
    t.bigint "parent_id"
    t.string "title", null: false
    t.integer "assets_count", default: 0
    t.integer "children_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["folderable_type", "folderable_id"], name: "index_stejar_folders_on_folderable"
    t.index ["parent_id"], name: "index_stejar_folders_on_parent_id"
  end

  create_table "stejar_nav_items", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.bigint "navigation_id", null: false
    t.bigint "parent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0
    t.string "svg"
    t.integer "children_count", default: 0
    t.string "target"
    t.index ["navigation_id"], name: "index_stejar_nav_items_on_navigation_id"
    t.index ["parent_id"], name: "index_stejar_nav_items_on_parent_id"
  end

  create_table "stejar_navigations", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.integer "nav_items_count", default: 0
    t.bigint "parent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_stejar_navigations_on_parent_id"
  end

  create_table "stejar_navs", force: :cascade do |t|
    t.string "title"
    t.string "dev_key"
    t.integer "sections_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stejar_pages", force: :cascade do |t|
    t.string "title"
    t.bigint "collection_id"
    t.string "layout"
    t.boolean "homepage", default: false, null: false
    t.integer "blocks_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.integer "children_count", default: 0, null: false
    t.index ["collection_id"], name: "index_stejar_pages_on_collection_id"
    t.index ["parent_id"], name: "index_stejar_pages_on_parent_id"
  end

  create_table "stejar_posts", force: :cascade do |t|
    t.string "title", limit: 255, null: false
    t.string "postable_type"
    t.bigint "postable_id"
    t.datetime "publish_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["postable_type", "postable_id"], name: "index_stejar_posts_on_postable"
  end

  create_table "stejar_statuses", force: :cascade do |t|
    t.string "statusable_type", null: false
    t.bigint "statusable_id", null: false
    t.string "status", default: "draft", null: false
    t.datetime "published_at"
    t.string "status_scheduled"
    t.datetime "status_scheduled_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "published_at_date_visible", default: true
    t.boolean "published_at_time_visible", default: true
    t.index ["status"], name: "index_stejar_statuses_on_status"
    t.index ["statusable_type", "statusable_id"], name: "index_stejar_statuses_on_statusable"
    t.index ["statusable_type", "statusable_id"], name: "index_stejar_statuses_on_statusable_type_and_statusable_id"
  end

  create_table "stejar_tag_items", force: :cascade do |t|
    t.bigint "tag_id", null: false
    t.string "taggable_type", null: false
    t.bigint "taggable_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["tag_id"], name: "index_stejar_tag_items_on_tag_id"
    t.index ["taggable_type", "taggable_id"], name: "index_stejar_tag_items_on_taggable"
  end

  create_table "stejar_tags", force: :cascade do |t|
    t.string "title", null: false
    t.string "dev_key"
    t.integer "pages_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title"], name: "index_stejar_tags_on_title"
  end

  create_table "stejar_translations", force: :cascade do |t|
    t.string "translatable_type"
    t.bigint "translatable_id"
    t.string "locale", limit: 5, null: false
    t.string "title"
    t.string "slug"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["translatable_type", "translatable_id"], name: "index_stejar_translations_on_translatable"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "subscribable_type", null: false
    t.bigint "subscribable_id", null: false
    t.boolean "is_active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["subscribable_type", "subscribable_id"], name: "index_subscriptions_on_subscribable"
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "phone_number"
    t.integer "role"
    t.string "status", default: "pending_email_confirmation", null: false
    t.string "verification_token"
    t.datetime "activated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "username"
    t.string "first_name", null: false
    t.boolean "terms_accepted", default: false, null: false
    t.boolean "newsletter_subscribed", default: false
    t.string "job_title"
    t.string "interests", default: [], array: true
    t.integer "invited_by"
    t.datetime "verification_token_generated_at"
    t.string "last_name"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["phone_number"], name: "index_users_on_phone_number"
    t.index ["username"], name: "index_users_on_username", unique: true
    t.index ["verification_token"], name: "index_users_on_verification_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "brad_agents", "users"
  add_foreign_key "brad_comments", "brad_comments", column: "replied_to", on_delete: :nullify
  add_foreign_key "brad_comments", "brad_tickets", column: "ticket_id"
  add_foreign_key "brad_comments", "users"
  add_foreign_key "brad_customers", "users"
  add_foreign_key "brad_department_agents", "brad_agents", column: "agent_id"
  add_foreign_key "brad_department_agents", "brad_departments", column: "department_id"
  add_foreign_key "brad_departments", "users", column: "creator_id"
  add_foreign_key "brad_faq_answers", "brad_faq_questions", column: "faq_question_id"
  add_foreign_key "brad_faq_questions", "brad_faqs", column: "faq_id"
  add_foreign_key "brad_form_field_options", "brad_form_fields", column: "form_field_id"
  add_foreign_key "brad_forms", "users", column: "creator_id"
  add_foreign_key "brad_ticket_values", "brad_form_fields", column: "form_field_id"
  add_foreign_key "brad_ticket_values", "brad_tickets", column: "ticket_id"
  add_foreign_key "brad_tickets", "brad_agents", column: "assigned_agent_id"
  add_foreign_key "brad_tickets", "brad_customers", column: "customer_id"
  add_foreign_key "brad_tickets", "brad_departments", column: "department_id"
  add_foreign_key "brad_tickets", "brad_forms", column: "form_id"
  add_foreign_key "brad_tickets", "brad_slas", column: "sla_id"
  add_foreign_key "brad_tickets", "brad_ticket_categories", column: "category_id"
  add_foreign_key "list_items", "lists"
  add_foreign_key "list_items", "stejar_pages", column: "page_id", on_delete: :cascade
  add_foreign_key "lists", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "stejar_assets", "stejar_folders", column: "folder_id"
  add_foreign_key "stejar_blocks", "stejar_blocks", column: "parent_id"
  add_foreign_key "stejar_blocks", "stejar_pages", column: "page_id"
  add_foreign_key "stejar_categories", "stejar_categories", column: "parent_id"
  add_foreign_key "stejar_category_items", "stejar_categories", column: "category_id"
  add_foreign_key "stejar_content_folders", "stejar_contents", column: "content_id"
  add_foreign_key "stejar_content_folders", "stejar_field_values", column: "field_value_id"
  add_foreign_key "stejar_content_folders", "stejar_folders", column: "folder_id"
  add_foreign_key "stejar_contents", "stejar_assets", column: "asset_id"
  add_foreign_key "stejar_contents", "stejar_elements", column: "element_id"
  add_foreign_key "stejar_contents", "stejar_pages", column: "page_id"
  add_foreign_key "stejar_elements", "stejar_blocks", column: "block_id"
  add_foreign_key "stejar_field_values", "stejar_assets", column: "asset_id"
  add_foreign_key "stejar_field_values", "stejar_fields", column: "field_id"
  add_foreign_key "stejar_field_values", "stejar_pages", column: "page_id"
  add_foreign_key "stejar_fields", "stejar_collections", column: "collection_id"
  add_foreign_key "stejar_folders", "stejar_folders", column: "parent_id"
  add_foreign_key "stejar_nav_items", "stejar_nav_items", column: "parent_id"
  add_foreign_key "stejar_nav_items", "stejar_navigations", column: "navigation_id"
  add_foreign_key "stejar_navigations", "stejar_navigations", column: "parent_id"
  add_foreign_key "stejar_pages", "stejar_collections", column: "collection_id"
  add_foreign_key "stejar_pages", "stejar_pages", column: "parent_id"
  add_foreign_key "stejar_tag_items", "stejar_tags", column: "tag_id"
  add_foreign_key "subscriptions", "users"
  add_foreign_key "users", "users", column: "invited_by"
end
