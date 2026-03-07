require "test_helper"

class PayGradeTest < ActiveSupport::TestCase
  # Matchers
  should have_many(:assignments)
  should have_many(:pay_grade_rates) if Object.const_defined?("PayGradeRate")

  # Validations
  should validate_presence_of(:level)
  should validate_uniqueness_of(:level).case_insensitive

  # Context 
  context "Given context" do
    setup do
      create_pay_grades
    end

    teardown do
      # PayGrade cannot be destroyed due to spec sheet constraints
    end

    # Scopes
    should "have active scope that returns only active pay grades" do
      assert_equal 5, PayGrade.active.size
      assert PayGrade.active.include?(@c1)
      deny PayGrade.active.include?(@c0)
    end

    should "have inactive scope that returns only inactive pay grades" do
      assert_equal 1, PayGrade.inactive.size
      assert_equal [@c0], PayGrade.inactive
    end

    should "list pay grades alphabetically by level" do
      assert_equal [@c0, @c1, @c2, @c3, @m1, @m2], PayGrade.alphabetical
    end

    # Methods
    should "have make_inactive method" do
      assert @c1.active
      @c1.make_inactive
      @c1.reload
      deny @c1.active
    end

    should "have make_active method" do
      deny @c0.active
      @c0.make_active
      @c0.reload
      assert @c0.active
    end

    should "return nil for current_rate when no rates exist" do
      pg = FactoryBot.create(:pay_grade, level: "X1", active: true)
      assert_nil pg.current_rate
    end

    should "return the current rate when pay grade has a current rate" do
      skip "PayGradeRate not required for checkpoint" unless Object.const_defined?("PayGradeRate")
      create_pay_grade_rates
      assert_equal @c1_t2, @c1.current_rate
      assert_equal 9.75, @c1.current_rate.rate
    end

    # Callbacks
    should "not allow pay grade to be destroyed" do
      deny @c1.destroy
      assert @c1.errors.added?(:base, "Pay grades cannot be destroyed")
      assert PayGrade.exists?(@c1.id)
    end
  end
end
