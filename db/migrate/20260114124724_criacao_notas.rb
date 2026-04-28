class CriacaoNotas < ActiveRecord::Migration[8.1]
  def change
    create_table :grades do |t|
      t.decimal :n1, precision: 10, scale: 2, null: true
      t.decimal :n2, precision: 10, scale: 2, null: true
      t.decimal :n3, precision: 10, scale: 2, null: true
      t.decimal :n4, precision: 10, scale: 2, null: true

      t.timestamps
    end
  end
end
