class CreateProductCarePurposes < ActiveRecord::Migration[8.1]
  def change
    # 商品の使う目的：商品と使う目的（多対多）をつなぐ中間テーブル
    # 1行＝「この商品にこの使う目的を選んだ」
    create_table :product_care_purposes, comment: "商品の使う目的" do |t|
      # product_id のインデックスは、下の複合ユニークインデックス（先頭が product_id）が兼ねるため作らない
      t.references :product, null: false, index: false, foreign_key: { on_delete: :cascade }, comment: "商品ID（どの商品か）"
      # care_purpose_id は複合インデックスの先頭ではないため、t.references のインデックスを残す
      t.references :care_purpose, null: false, foreign_key: { on_delete: :restrict }, comment: "使う目的ID（どの使う目的か）"
      t.datetime :created_at, null: false, comment: "作成日時"
      t.datetime :updated_at, null: false, comment: "更新日時"

      # 同じ商品に同じ使う目的が2回つかないように、組み合わせをユニークにする
      t.index [ :product_id, :care_purpose_id ], unique: true
    end
  end
end
