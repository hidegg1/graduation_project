class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :name
      t.integer :usage_pattern
      t.boolean :use_morning
      t.boolean :use_night
      t.integer :weekly_count
      t.text :ingredients
      t.text :memo
      t.string :reference_url
      t.date :started_on

      t.timestamps
    end
  end
end
