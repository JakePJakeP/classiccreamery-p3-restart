require "test_helper"

class PayGradeRateTest < ActiveSupport::TestCase
  # Matchers
  should belong_to(:pay_grade)

  context "Given context" do
    setup do
      create_pay_grades
      create_pay_grade_rates
    end

    should "have required associations and attributes" do
      assert_equal @c1, @c1_t2.pay_grade
      assert_equal 9.75, @c1_t2.rate
      assert @c1_t2.start_date.present?
    end
  end
end
