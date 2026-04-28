# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_27_192152) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "grades", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "n1", precision: 10, scale: 2
    t.decimal "n2", precision: 10, scale: 2
    t.decimal "n3", precision: 10, scale: 2
    t.decimal "n4", precision: 10, scale: 2
    t.bigint "school_grade_id", null: false
    t.bigint "student_id", null: false
    t.bigint "subject_id", null: false
    t.datetime "updated_at", null: false
    t.index ["school_grade_id"], name: "index_grades_on_school_grade_id"
    t.index ["student_id"], name: "index_grades_on_student_id"
    t.index ["subject_id"], name: "index_grades_on_subject_id"
  end

  create_table "school_grades", force: :cascade do |t|
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.string "level", null: false
    t.string "name", null: false
    t.integer "order", null: false
    t.datetime "updated_at", null: false
  end

  create_table "students", force: :cascade do |t|
    t.text "address"
    t.date "birth_date"
    t.string "cpf"
    t.datetime "created_at", null: false
    t.string "email"
    t.date "enrollment_date"
    t.string "gender"
    t.string "guardian_name"
    t.string "name", null: false
    t.string "phone"
    t.string "registration_number", null: false
    t.bigint "school_grade_id", null: false
    t.string "status", default: "active"
    t.datetime "updated_at", null: false
    t.index ["school_grade_id"], name: "index_students_on_school_grade_id"
  end

  create_table "subjects", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "grades", "school_grades"
  add_foreign_key "grades", "students"
  add_foreign_key "grades", "subjects"
  add_foreign_key "students", "school_grades"
end
