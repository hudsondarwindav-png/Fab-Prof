class GradesController < ApplicationController
  before_action :set_student
  before_action :set_grade, only: [ :edit, :update ]
  def new
    @grade = @student.grades.build
    @subjects = Subject.all # Carrega todas as matérias para o select
  end

  def create
    @grade = @student.grades.build(grade_params)

    @grade.school_grade_id = @student.school_grade_id

    if @grade.save
      redirect_to students_path(@student), notice: "Notas de #{ @grade.subject.name } lançadas!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @grade.update(grade_params)
      # O status :see_other é importante para o Turbo redirecionar a página inteira após fechar o modal
      redirect_to student_path(@student), notice: "Notas atualizadas!", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_student
    # O params[:student_id] vem da URL: /students/:student_id/grades/new
    @student = Student.find(params[:student_id])
  end

  def grade_params
    params.require(:grade).permit(:n1, :n2, :n3, :n4, :subject_id)
  end

  def set_grade
    @grade = @student.grades.find(params[:id])
  end
end
