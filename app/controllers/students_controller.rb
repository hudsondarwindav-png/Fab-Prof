class StudentsController < ApplicationController
  before_action :set_student, only: [ :show, :edit, :update, :destroy ] # Adicione aqui as ações
  def new
    @student = Student.new
  end

  def create
    @student = Student.new(student_params)

    if @student.save
      redirect_to students_path, notice: "Aluno cadastrado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @students = Student.includes(:school_grade).all
  end

  def edit
    @student
  end
  def update
    if @student.update(student_params)
      redirect_to students_path, notice: "Dados do aluno atualizadas com sucesso!"
    else
        render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @student.destroy

    redirect_to students_path, notice: "Aluno foi excluido com sucesso", status: :see_other
  end


  private

  def set_student
    @student = Student.find(params[:id])
  end

  def student_params
    params.require(:student).permit(
    :name, :birth_date, :cpf, :gender,
    :registration_number, :status, :enrollment_date,
    :school_grade_id, # Importante: usamos o ID para o relacionamento
    :guardian_name, :phone, :email, :address)
  end
end
