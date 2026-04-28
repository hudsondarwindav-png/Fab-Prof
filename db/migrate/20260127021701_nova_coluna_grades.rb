class NovaColunaGrades < ActiveRecord::Migration[8.1]
  def change
    # 'add_reference' é o comando mais completo para relacionamentos
    add_reference :grades, :student, null: false, foreign_key: true
  end
end
