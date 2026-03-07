module Contexts
  module Assignments

    def create_assignments
      # Expects create_pay_grades to have been called (provides @c1, etc.)
      pg = defined?(@c1) ? @c1 : FactoryBot.create(:pay_grade, level: "C1", active: true)
      @assign_ed = FactoryBot.create(:assignment, employee: @ed, store: @cmu, pay_grade: pg)
      @assign_ralph = FactoryBot.create(:assignment, employee: @ralph, store: @oakland, pay_grade: pg, start_date: 10.months.ago.to_date, end_date: nil)
      @assign_cindy = FactoryBot.create(:assignment, employee: @cindy, store: @cmu, pay_grade: pg, start_date: 14.months.ago.to_date, end_date: nil)
      @assign_ben = FactoryBot.create(:assignment, employee: @ben, store: @cmu, pay_grade: pg, start_date: 2.years.ago.to_date, end_date: 6.months.ago.to_date)
      @promote_ben = FactoryBot.create(:assignment, employee: @ben, store: @cmu, pay_grade: pg, start_date: 6.months.ago.to_date, end_date: nil)
      @assign_kathryn = FactoryBot.create(:assignment, employee: @kathryn, store: @oakland, pay_grade: pg, start_date: 10.months.ago.to_date, end_date: nil)
    end
    
    def destroy_assignments
      @assign_ed.destroy
      @assign_ralph.destroy
      @assign_cindy.destroy
      @assign_ben.destroy
      @promote_ben.destroy
      @assign_kathryn.destroy
    end

  end
end