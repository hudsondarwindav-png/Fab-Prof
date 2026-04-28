class Student < ApplicationRecord
  belongs_to :school_grade

  has_many :grades, dependent: :destroy

  validates :name, :registration_number, :school_grade_id, presence: true

  # Validação de formato (opcional, mas muito útil)
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :registration_number, uniqueness: true # Garante que não existam dois alunos com a mesma matrícula

  def general_average
    return 0.0 if grades.empty?

    # Mapeia as médias de cada disciplina e faz a média delas
    total_averages = grades.map(&:average)
    (total_averages.sum / total_averages.size).round(1)
  end
end
