class Grade < ApplicationRecord
  # regra de negocio iram aqui
  belongs_to :student
  belongs_to :school_grade
  belongs_to :subject # pertence a subject

  validates :student_id, uniqueness: {
    scope: [ :school_grade_id, :subject_id ],
    message: "já possui notas para esta matéria nesta série"
  }
  # Valida que n1, n2, n3 e n4 devem estar entre 0 e 10 - permite null
  validates :n1, :n2, :n3, :n4,
            allow_nil: true,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }

  def average
    # Transforma nil em 0 para não quebrar o cálculo
    valid_grades = [ n1.to_f, n2.to_f, n3.to_f, n4.to_f ]
    (valid_grades.sum / 4.0).round(1)
  end

  def approved?
    average >= 6.0
  end
end
