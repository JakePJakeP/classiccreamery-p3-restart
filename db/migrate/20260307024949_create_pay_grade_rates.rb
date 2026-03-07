class CreatePayGradeRates < ActiveRecord::Migration[8.1]
  def change
    create_table :pay_grade_rates do |t|
      t.references :pay_grade, null: false, foreign_key: true
      t.decimal :rate
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
