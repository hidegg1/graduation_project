class CreateProductCarePurposes < ActiveRecord::Migration[8.1]
  def change
    create_table :product_care_purposes do |t|
      t.references :product, null: false, foreign_key: true
      t.references :care_purpose, null: false, foreign_key: true

      t.timestamps
    end
  end
end
