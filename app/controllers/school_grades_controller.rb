# app/controllers/school_grades_controller.rb
class SchoolGradesController < ApplicationController
  # Este controlador serve para criar a TURMA (ex: Informática 1, Edificações 2)
  def index
    @school_grades = SchoolGrade.all.order(:name)
  end

  def new
    @school_grade = SchoolGrade.new
  end

  def create
    @school_grade = SchoolGrade.new(params.require(:school_grade).permit(:name))
    if @school_grade.save
      redirect_to school_grades_path, notice: "Turma cadastrada!"
    else
      render :new
    end
  end
end
