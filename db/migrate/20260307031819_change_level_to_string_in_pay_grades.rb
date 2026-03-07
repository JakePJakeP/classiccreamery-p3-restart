class ChangeLevelToStringInPayGrades < ActiveRecord::Migration[8.1]
  def change
    change_column :pay_grades, :level, :string
  end
end
