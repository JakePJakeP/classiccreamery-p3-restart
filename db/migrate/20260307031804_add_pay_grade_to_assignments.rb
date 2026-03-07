class AddPayGradeToAssignments < ActiveRecord::Migration[8.1]
  def change
    add_reference :assignments, :pay_grade, null: false, foreign_key: true
  end
end
