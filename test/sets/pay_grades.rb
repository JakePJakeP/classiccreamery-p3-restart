module Contexts
  module PayGrades

    def create_pay_grades
      @m1 = FactoryBot.create(:pay_grade, level: "M1", active: true)
      @m2 = FactoryBot.create(:pay_grade, level: "M2", active: true)
      @c0 = FactoryBot.create(:pay_grade, level: "C0", active: false)
      @c1 = FactoryBot.create(:pay_grade, level: "C1", active: true)
      @c2 = FactoryBot.create(:pay_grade, level: "C2", active: true)
      @c3 = FactoryBot.create(:pay_grade, level: "C3", active: true)
    end
    
    def destroy_pay_grades
      @c0.destroy
      @c1.destroy
      @c2.destroy
      @c3.destroy
      @m1.destroy
      @m2.destroy
    end

  end
end