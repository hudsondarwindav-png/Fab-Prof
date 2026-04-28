class Alunos < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      # Identificação
      t.string :name, null: false
      t.date   :birth_date
      t.string :cpf
      t.string :gender

      # Escolar
      t.string :registration_number, null: false
      t.string :status, default: "active"
      t.date   :enrollment_date

      # Relacionamento
      t.references :school_grade, null: false, foreign_key: true

      # Contato
      t.string :guardian_name
      t.string :phone
      t.string :email
      t.text   :address

      t.timestamps
    end
  end
end
