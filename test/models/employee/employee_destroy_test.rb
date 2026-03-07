require 'test_helper'

class EmployeeDestroyTest < ActiveSupport::TestCase

  context "Given context" do
    setup do
      create_employees
      create_stores
      create_pay_grades
      create_assignments
    end

    teardown do
      [@assign_ed, @assign_ralph, @assign_cindy, @assign_ben, @promote_ben, @assign_kathryn].each do |a|
        a&.destroy if a && Assignment.exists?(a.id)
      end
      destroy_stores
    end

    should "allow destroy when employee has no current assignment" do
      emp = FactoryBot.create(:employee, first_name: "Temp", last_name: "User", username: "tempuser")
      assert emp.destroy
      deny Employee.exists?(emp.id)
    end

    should "allow destroy when employee has current assignment (callback terminates it then employee and assignments are destroyed)" do
      assert @kathryn.destroy
      deny Employee.exists?(@kathryn.id)
    end

  end
end
