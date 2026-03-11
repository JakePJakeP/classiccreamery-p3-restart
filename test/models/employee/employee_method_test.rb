require 'test_helper'

class EmployeeMethodTest < ActiveSupport::TestCase

  # Context
  context "Given context" do
    setup do 
      create_employees
    end
    
    teardown do
      # destroy_employees
    end

    # test the method 'name'
    should "shows name as last, first name" do
      assert_equal "Heimann, Alex", @alex.name
    end   
    
    # test the method 'proper_name'
    should "shows proper name as first and last name" do
      assert_equal "Alex Heimann", @alex.proper_name
    end 

    # test 'make_active' method
    should "have a make_active method" do
      deny @chuck.active
      @chuck.make_active
      @chuck.reload
      assert @chuck.active
    end

    # test 'make_inactive' method
    should "have a make_inactive method" do
      assert @ralph.active
      @ralph.make_inactive
      @ralph.reload
      deny @ralph.active
    end

    # test the method 'over_18?'
    should "shows that over_18? boolean method works" do
      assert @ed.over_18?
      deny @cindy.over_18?
    end

    # FAQ: age method is on Employee model, not Shifts
    should "have age method that returns employee age from date_of_birth" do
      assert_respond_to @alex, :age
      assert @ed.age.is_a?(Integer) if @ed.date_of_birth.present?
      assert_nil FactoryBot.build(:employee, date_of_birth: nil).age
    end

    # test the method 'current_assignment'
    should "shows return employee's current assignment, if it exists" do
      create_stores
      create_assignments
      # has an assignment
      assert_equal @assign_kathryn, @kathryn.current_assignment
      # has multiple assignments, one is current
      assert_equal @promote_ben, @ben.current_assignment
      # has no assignments, should be nil
      assert_nil @alex.current_assignment
      destroy_assignments
      destroy_stores
    end

    should "return employee when username and password are valid" do
      emp = Employee.authenticate("alex", "secret")
      assert_equal @alex, emp
    end

    should "return false when password is wrong" do
      assert_equal false, Employee.authenticate("alex", "wrong")
    end

    should "return false when username not found" do
      assert_equal false, Employee.authenticate("nobody", "secret")
    end

    should "instance authenticate returns self when password matches" do
      assert_equal @alex, @alex.authenticate("secret")
    end

    should "instance authenticate returns false when password does not match" do
      assert_equal false, @alex.authenticate("wrong")
    end

    should "return nil for current_pay_grade when employee has no current assignment" do
      assert_nil @alex.current_pay_grade
    end

    should "return pay grade level string for current_pay_grade when employee has current assignment" do
      create_stores
      create_pay_grades
      create_assignments
      assert_equal "C1", @kathryn.current_pay_grade
      destroy_assignments
      destroy_stores
    end

    should "return nil for pay_grade_on when no assignment for date" do
      assert_nil @alex.pay_grade_on(5.years.ago.to_date)
    end

    should "return pay grade level for pay_grade_on when assignment exists for date" do
      create_stores
      create_pay_grades
      create_assignments
      date_in_range = 2.months.ago.to_date
      assert_equal "C1", @kathryn.pay_grade_on(date_in_range)
      destroy_assignments
      destroy_stores
    end

    should "return nil for current_pay_rate when employee has no current assignment" do
      assert_nil @alex.current_pay_rate
    end

    should "return nil for pay_rate_on when no assignment for date" do
      assert_nil @alex.pay_rate_on(5.years.ago.to_date)
    end

    should "return current pay rate when employee has current assignment and pay grade has rate" do
      skip "PayGradeRate not required for checkpoint" unless Object.const_defined?("PayGradeRate")
      create_stores
      create_pay_grades
      create_pay_grade_rates
      create_assignments
      assert_equal 9.75, @kathryn.current_pay_rate
      destroy_assignments
      destroy_pay_grade_rates
      destroy_stores
    end

    should "return pay rate for pay_rate_on when assignment and rate exist for date" do
      skip "PayGradeRate not required for checkpoint" unless Object.const_defined?("PayGradeRate")
      create_stores
      create_pay_grades
      create_pay_grade_rates
      create_assignments
      date_in_range = 2.months.ago.to_date
      assert_equal 9.75, @kathryn.pay_rate_on(date_in_range)
      destroy_assignments
      destroy_pay_grade_rates
      destroy_stores
    end

  end
end
