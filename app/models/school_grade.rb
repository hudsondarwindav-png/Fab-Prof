class SchoolGrade < ApplicationRecord
  has_many :students

  def average_grade
    # Pega todas as notas de todos os alunos desta turma
    all_grades = Grade.where(student_id: students.pluck(:id))
    return nil if all_grades.empty?

    # Calcula a média das médias
    averages = all_grades.map(&:average)
    (averages.sum / averages.size).round(1)
  end
end
