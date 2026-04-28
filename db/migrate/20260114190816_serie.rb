class Serie < ActiveRecord::Migration[8.1]
  create_table :school_grades do |t| # serie
    t.string  :name, null: false     # nome
    t.string  :level, null: false    # nivel       # elementary / high
    t.integer :order, null: false    # ordem
    t.boolean :active, default: true # ativo

    t.timestamps
  end
end
