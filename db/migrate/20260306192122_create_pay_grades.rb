class CreatePayGrades < ActiveRecord::Migration[8.1]
  def change
    create_table :pay_grades do |t|
      t.integer :level
      t.boolean :active

      t.timestamps
    end
  end
end
