
puts "Limpando dados antigos (opcional)..."
 SchoolGrade.destroy_all # Descomente se quiser resetar a tabela sempre que rodar o seed
 Subject.destroy_all

puts "Criando Séries Escolares (School Grades)..."

estrutura_escolar = {
  "Fundamental" => ['1º Ano', '2º Ano', '3º Ano', '4º Ano', '5º Ano', '6º Ano', '7º Ano', '8º Ano', '9º Ano'],
  "Médio"       => ['1º Ano Ensino Médio', '2º Ano Ensino Médio', '3º Ano Ensino Médio']
}

contador_ordem = 1

estrutura_escolar.each do |nivel, turmas|
  turmas.each do |turma|
    sg = SchoolGrade.find_or_initialize_by(name: turma, level: nivel)
    sg.order = contador_ordem
    sg.active = true
    sg.save!
    
    contador_ordem += 1
  end
end

puts "Criando Matérias (Subjects)..."

materias = [
  'Matemática', 'Português', 'Ciências', 'História', 
  'Geografia', 'Inglês', 'Educação Física', 'Sociologia', 
  'Química', 'Física', 'Biologia' , 'Artes' , 'Filosofia',
  'Religião'
]

materias.each do |materia|
  Subject.find_or_create_by!(name: materia)
end

puts "Banco de dados semeado com sucesso! 🌱"