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

ActiveRecord::Schema[8.1].define(version: 2026_12_22_013412) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "care_purposes", comment: "使う目的", force: :cascade do |t|
    t.string "name", null: false, comment: "使う目的の名前（保湿・乾燥・ニキビ・毛穴・日焼け対策など）"
    t.datetime "created_at", null: false, comment: "作成日時"
    t.datetime "updated_at", null: false, comment: "更新日時"
    t.index ["name"], name: "index_care_purposes_on_name", unique: true
  end

  create_table "categories", comment: "種類", force: :cascade do |t|
    t.string "name", null: false, comment: "種類の名前（化粧水・乳液・日焼け止め・パックなど）"
    t.integer "default_usage_pattern", null: false, comment: "使い方の初期値（enum：毎日・週◯回・肌の調子に合わせて）"
    t.boolean "default_use_morning", default: false, null: false, comment: "朝に使うかの初期値"
    t.boolean "default_use_night", default: false, null: false, comment: "夜に使うかの初期値"
    t.integer "default_weekly_count", comment: "週の回数の初期値（1〜6。週◯回のときだけ）"
    t.datetime "created_at", null: false, comment: "作成日時"
    t.datetime "updated_at", null: false, comment: "更新日時"
    t.index ["name"], name: "index_categories_on_name", unique: true
  end

  create_table "product_care_purposes", comment: "商品の使う目的", force: :cascade do |t|
    t.bigint "product_id", null: false, comment: "商品ID（どの商品か）"
    t.bigint "care_purpose_id", null: false, comment: "使う目的ID（どの使う目的か）"
    t.datetime "created_at", null: false, comment: "作成日時"
    t.datetime "updated_at", null: false, comment: "更新日時"
    t.index ["care_purpose_id"], name: "index_product_care_purposes_on_care_purpose_id"
    t.index ["product_id", "care_purpose_id"], name: "index_product_care_purposes_on_product_id_and_care_purpose_id", unique: true
  end

  create_table "products", comment: "商品", force: :cascade do |t|
    t.bigint "user_id", null: false, comment: "ユーザーID（誰の商品か）"
    t.bigint "category_id", null: false, comment: "種類ID（化粧水・乳液など）"
    t.string "name", null: false, comment: "商品名"
    t.integer "usage_pattern", default: 0, null: false, comment: "使い方（enum：毎日・週◯回・肌の調子に合わせて）"
    t.boolean "use_morning", default: false, null: false, comment: "朝に使うか"
    t.boolean "use_night", default: false, null: false, comment: "夜に使うか"
    t.integer "weekly_count", comment: "週の目安の回数（1〜6。週◯回のときだけ）"
    t.text "ingredients", comment: "成分"
    t.text "memo", comment: "メモ"
    t.string "reference_url", comment: "参考にした投稿のURL"
    t.date "started_on", comment: "使い始めた日"
    t.datetime "created_at", null: false, comment: "作成日時"
    t.datetime "updated_at", null: false, comment: "更新日時"
    t.index ["category_id"], name: "index_products_on_category_id"
    t.index ["user_id"], name: "index_products_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "product_care_purposes", "care_purposes", on_delete: :restrict
  add_foreign_key "product_care_purposes", "products", on_delete: :cascade
  add_foreign_key "products", "categories", on_delete: :restrict
  add_foreign_key "products", "users", on_delete: :cascade
end
