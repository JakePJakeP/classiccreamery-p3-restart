require "test_helper"

class PayGradeRateTest < ActiveSupport::TestCase
  # Matchers
  should belong_to(:pay_grade)

  # Validations
  should validate_presence_of(:pay_grade_id)
  should validate_presence_of(:start_date)
  should allow_value(0.01).for(:rate)
  should allow_value(10.50).for(:rate)
  should_not allow_value(0).for(:rate)
  should_not allow_value(-1).for(:rate)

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

    should "reject pay_grade_id that is not active in the system" do
      inactive_rate = FactoryBot.build(:pay_grade_rate, pay_grade: @c0, rate: 8.00, start_date: 1.month.ago.to_date)
      deny inactive_rate.valid?
      assert_includes inactive_rate.errors[:pay_grade_id], "is not active in the system"
    end

    # Scopes
    should "have current scope returning only current rates" do
      current_rates = PayGradeRate.current
      assert current_rates.include?(@c1_t2)
      assert current_rates.include?(@c2_t1)
      assert current_rates.include?(@c3_t0)
      assert current_rates.include?(@m1_t1)
      assert current_rates.include?(@m2_t0)
      deny current_rates.include?(@c1_t0)
      deny current_rates.include?(@c1_t1)
    end

    should "have chronological scope ordering by start_date" do
      chronological = PayGradeRate.for_pay_grade(@c1).chronological
      assert_equal [@c1_t0, @c1_t1, @c1_t2], chronological.to_a
    end

    should "have for_pay_grade scope returning rates for given pay grade" do
      c1_rates = PayGradeRate.for_pay_grade(@c1)
      assert_equal 3, c1_rates.size
      assert c1_rates.include?(@c1_t0)
      assert c1_rates.include?(@c1_t1)
      assert c1_rates.include?(@c1_t2)
      deny c1_rates.include?(@c2_t0)
    end

    should "have for_date scope returning rates effective on given date" do
      # 6 months ago: @c1_t1 is effective (start 12mo ago, end 2mo ago); @c2_t1 is effective (start 11mo ago, no end)
      mid_date = 6.months.ago.to_date
      rates_on_date = PayGradeRate.for_date(mid_date)
      assert rates_on_date.include?(@c1_t1), "c1_t1 should be effective on mid_date"
      assert rates_on_date.include?(@c2_t1), "c2_t1 should be effective on mid_date"
      deny rates_on_date.include?(@c1_t0), "c1_t0 (ended 12mo ago) should not be effective on mid_date"
    end

    should "not allow pay grade rate to be destroyed" do
      deny @c1_t2.destroy
      assert @c1_t2.errors.added?(:base, "Pay grade rates cannot be destroyed")
      assert PayGradeRate.exists?(@c1_t2.id)
    end

    should "end current rate of pay grade before adding a new rate" do
      current_before = @c1.current_rate
      assert_equal @c1_t2, current_before
      assert current_before.end_date.nil?

      new_rate = FactoryBot.create(:pay_grade_rate, pay_grade: @c1, rate: 10.00, start_date: Date.current, end_date: nil)
      current_before.reload
      assert_equal Date.current, current_before.end_date
      assert_equal new_rate, @c1.reload.current_rate
    end
  end
end
