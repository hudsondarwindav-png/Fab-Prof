# app/controllers/school_grades_controller.rb
class SchoolGradesController < ApplicationController
  before_action :set_school_grade, only: [ :show, :edit, :update, :destroy ] # Adicione aqui as ações
  
  def show
    @school_grade
  end

  def edit
    @school_grade
  end

  def update
    if @school_grade.update(school_grade_params)
      redirect_to school_grades_path, notice: "Dados da turma atualizados com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end 

  def destroy
    @school_grade.destroy
    redirect_to school_grades_path, notice: "Turma foi excluida com sucesso", status: :see_other
  end

  def index
    @school_grades = SchoolGrade.all.order(:name)
  end

  def new
    @school_grade = SchoolGrade.new
  end

  def create
    @school_grade = SchoolGrade.new(school_grade_params)
    if @school_grade.save
      redirect_to school_grades_path, notice: "Turma cadastrada!"
    else
      render :new
    end
  end

  private

  def set_school_grade
    @school_grade = SchoolGrade.find(params[:id])
  end

  def school_grade_params
    params.require(:school_grade).permit(:name, :level, :order)
  end
end
