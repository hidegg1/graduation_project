class CreateCarePurposes < ActiveRecord::Migration[8.1]
  def change
    create_table "care_purposes", force: :cascade, comment: "使う目的" do |t|
      t.string "name", null: false, comment: "使う目的の名前（保湿・乾燥・ニキビ・毛穴・日焼け対策など）"
      t.datetime "created_at", null: false, comment: "作成日時"
      t.datetime "updated_at", null: false, comment: "更新日時"
      # 同じ名前の使う目的が2つあると選ぶときに迷うため、name をユニークにする
      t.index [ "name" ], name: "index_care_purposes_on_name", unique: true
    end
  end
end
