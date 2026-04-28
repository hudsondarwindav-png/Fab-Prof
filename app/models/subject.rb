class Subject < ApplicationRecord
  has_many :grades # tem muitas grades

  def general_average
    return 0.0 if grades.empty?
    (grades.map(&:average).sum / grades.count).round(1)
  end

  def students_count
    grades.pluck(:student_id).uniq.count
  end
end
