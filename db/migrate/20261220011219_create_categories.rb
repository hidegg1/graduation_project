class CreateCategories < ActiveRecord::Migration[8.1]
  def change
  # 種類：種類ごとに、使い方・使う時間・週の回数の初期値を持つマスタ
  # データは seed で入れる
  create_table "categories", force: :cascade, comment: "種類" do |t|
    t.string "name", null: false, comment: "種類の名前（化粧水・乳液・日焼け止め・パックなど）"
    t.integer "default_usage_pattern", null: false, comment: "使い方の初期値（enum：毎日・週◯回・肌の調子に合わせて）"
    t.boolean "default_use_morning", default: false, null: false, comment: "朝に使うかの初期値"
    t.boolean "default_use_night", default: false, null: false, comment: "夜に使うかの初期値"
    t.integer "default_weekly_count", comment: "週の回数の初期値（1〜6。週◯回のときだけ）"
    t.datetime "created_at", null: false, comment: "作成日時"
    t.datetime "updated_at", null: false, comment: "更新日時"
    # 同じ名前の種類が2つあると選ぶときに迷うため、name をユニークにする
    t.index [ "name" ], name: "index_categories_on_name", unique: true
  end
  end
end
