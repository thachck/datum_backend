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

ActiveRecord::Schema[8.0].define(version: 0) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  # Custom types defined in this database.
  # Note that some types may not work with other database engines. Be careful if changing database.
  create_enum "gridFieldKind", ["Extraction"]
  create_enum "gridKind", ["Abstract"]

  create_table "_prisma_migrations", id: { type: :string, limit: 36 }, force: :cascade do |t|
    t.string "checksum", limit: 64, null: false
    t.timestamptz "finished_at"
    t.string "migration_name", limit: 255, null: false
    t.text "logs"
    t.timestamptz "rolled_back_at"
    t.timestamptz "started_at", default: -> { "now()" }, null: false
    t.integer "applied_steps_count", default: 0, null: false
  end

  create_table "grid_fields", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.integer "grid_id", null: false
    t.text "field_name", null: false
    t.text "display_name", null: false
    t.enum "kind", null: false, enum_type: "\"gridFieldKind\""
    t.index ["grid_id", "field_name"], name: "uq_grid_field__grid_id_field_name", unique: true
    t.index ["grid_id"], name: "ix_grid_field__grid_id"
  end

  create_table "grid_view_fields", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.integer "grid_view_id", null: false
    t.integer "grid_field_id", null: false
    t.boolean "is_visible", default: true, null: false
    t.boolean "is_pinned", default: false, null: false
    t.integer "display_order", default: 0, null: false
    t.integer "width", null: false
    t.index ["grid_field_id"], name: "ix_grid_view_field__grid_field_id"
    t.index ["grid_view_id", "grid_field_id"], name: "uq_grid_view_field__view_field", unique: true
    t.index ["grid_view_id"], name: "ix_grid_view_field__grid_view_id"
  end

  create_table "grid_view_users", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.integer "grid_view_id", null: false
    t.integer "user_id", null: false
    t.index ["grid_view_id", "user_id"], name: "uq_grid_view_user__grid_view_id_user_id", unique: true
    t.index ["user_id"], name: "ix_grid_view_user__user_id"
  end

  create_table "grid_views", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.integer "grid_id", null: false
    t.text "name", null: false
    t.integer "created_by_id", null: false
    t.boolean "is_default", default: false, null: false
    t.jsonb "filters", null: false
    t.jsonb "sorting", null: false
    t.boolean "is_public", default: false, null: false
    t.index ["created_by_id", "is_public"], name: "ix_grid_view__created_by_id_is_public"
    t.index ["grid_id"], name: "ix_grid_view__grid_id"
    t.index ["is_default"], name: "ix_grid_view__is_default"
  end

  create_table "grids", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.text "name", null: false
    t.text "description"
    t.integer "organization_id", null: false
    t.enum "kind", null: false, enum_type: "\"gridKind\""
    t.index ["organization_id", "kind"], name: "uq_grid__organization_id_kind", unique: true
    t.index ["organization_id"], name: "ix_grid__organization_id"
  end

  create_table "memberships", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.integer "user_id", null: false
    t.integer "organization_id", null: false
    t.text "role", null: false
    t.boolean "is_active", default: true, null: false
    t.index ["user_id", "organization_id"], name: "uq_membership__user_org", unique: true
  end

  create_table "organizations", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.text "name", null: false
    t.timestamptz "deleted_at", precision: 3
  end

  create_table "users", id: :serial, force: :cascade do |t|
    t.timestamptz "created_at", precision: 3, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.timestamptz "updated_at", precision: 3, null: false
    t.text "sub", null: false
    t.text "email", null: false
    t.text "name", null: false
    t.timestamptz "deleted_at", precision: 3
    t.index ["email"], name: "uq_user__email", unique: true
    t.index ["sub"], name: "users_sub_key", unique: true
  end

  add_foreign_key "grid_fields", "grids", name: "grid_fields_grid_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_view_fields", "grid_fields", name: "grid_view_fields_grid_field_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_view_fields", "grid_views", name: "grid_view_fields_grid_view_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_view_users", "grid_views", name: "grid_view_users_grid_view_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_view_users", "users", name: "grid_view_users_user_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_views", "grids", name: "grid_views_grid_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grid_views", "users", column: "created_by_id", name: "grid_views_created_by_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "grids", "organizations", name: "grids_organization_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "memberships", "organizations", name: "memberships_organization_id_fkey", on_update: :cascade, on_delete: :restrict
  add_foreign_key "memberships", "users", name: "memberships_user_id_fkey", on_update: :cascade, on_delete: :restrict
end
