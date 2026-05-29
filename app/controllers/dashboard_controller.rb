class DashboardController < ApplicationController
  def index
    @total_students = Student.count
    @active_students = Student.count # Ajuste se tiver coluna status
    @total_classes = SchoolGrade.count
    @available_slots = 10 # Exemplo fixo

    # Cálculo de média global otimizado via SQL
    # Soma as 4 colunas e divide por 4, tratando nulos como 0
    @global_average = Grade.average(
      "(COALESCE(n1, 0) + COALESCE(n2, 0) + COALESCE(n3, 0) + COALESCE(n4, 0)) / 4.0"
    ).to_f.round(1)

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
