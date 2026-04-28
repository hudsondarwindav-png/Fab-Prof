class DashboardController < ApplicationController
  def index
    @total_students = Student.count
    @active_students = Student.count # Ajuste se tiver coluna status
    @total_classes = SchoolGrade.count
    @available_slots = 10 # Exemplo fixo

    # Exemplo de cálculo de média global (pode ser pesado, use com calma)
    all_grades = Grade.all
    @global_average = all_grades.any? ? (all_grades.map(&:average).sum / all_grades.count).round(1) : 0
    @approval_rate = 71 # Exemplo fixo por enquanto
    @approved_count = 5

    # Simulação de dados para o gráfico de barras
    @classes_performance = SchoolGrade.all.map do |grade|
      { name: grade.name, avg: (rand(5.0..9.5)).round(1) }
    end

    # Top 5 Alunos (precisaria de um método de média no model Student)
    @top_students = Student.all.sort_by(&:general_average).reverse.first(5)
  end
end
