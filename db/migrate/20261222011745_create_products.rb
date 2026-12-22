class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    # 商品：ユーザーが持っているスキンケア商品と、その使い方
    create_table :products, comment: "商品" do |t|
      # カラム・インデックス・外部キーをまとめて作る
      t.references :user, null: false, foreign_key: { on_delete: :cascade }, comment: "ユーザーID（誰の商品か）"
      t.references :category, null: false, foreign_key: { on_delete: :restrict }, comment: "種類ID（化粧水・乳液など）"
      t.string :name, null: false, comment: "商品名"
      t.integer :usage_pattern, default: 0, null: false, comment: "使い方（enum：毎日・週◯回・肌の調子に合わせて）"
      t.boolean :use_morning, default: false, null: false, comment: "朝に使うか"
      t.boolean :use_night, default: false, null: false, comment: "夜に使うか"
      t.integer :weekly_count, comment: "週の目安の回数（1〜6。週◯回のときだけ）"
      t.text :ingredients, comment: "成分"
      t.text :memo, comment: "メモ"
      t.string :reference_url, comment: "参考にした投稿のURL"
      t.date :started_on, comment: "使い始めた日"
      t.datetime :created_at, null: false, comment: "作成日時"
      t.datetime :updated_at, null: false, comment: "更新日時"
    end
  end
end
