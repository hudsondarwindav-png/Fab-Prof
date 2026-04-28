class AddSchoolGradeToGrades < ActiveRecord::Migration[8.1]
  def change
    add_reference :grades, :school_grade, null: true, foreign_key: true
  end
end
