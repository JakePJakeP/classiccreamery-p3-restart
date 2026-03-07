require 'test_helper'

class AssignmentCallbackTest < ActiveSupport::TestCase
  # Context
  context "Given context" do
    setup do 
      create_stores
      create_employees
      create_pay_grades
      create_assignments
    end

    should "end the current assignment if it exists before adding a new assignment for an employee" do
      @promote_kathryn = FactoryBot.create(:assignment, employee: @kathryn, store: @oakland, pay_grade: @c1, start_date: 1.day.ago.to_date, end_date: nil)
      assert_equal 1.day.ago.to_date, @assign_kathryn.reload.end_date
      @promote_kathryn.destroy
    end

    should "not update end_date when employee has no current assignment" do
      assign_alex = FactoryBot.create(:assignment, employee: @alex, store: @oakland, pay_grade: @c1, start_date: 1.day.ago.to_date, end_date: nil)
      assert assign_alex.persisted?
      assert_equal assign_alex, @alex.reload.current_assignment
      assign_alex.destroy
    end

  end
end
