class AddSubjectToGrades < ActiveRecord::Migration[8.1]
  def change
    add_reference :grades, :subject, null: false, foreign_key: true
  end
end
