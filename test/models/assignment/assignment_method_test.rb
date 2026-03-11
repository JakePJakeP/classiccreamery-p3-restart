require 'test_helper'

class AssignmentMethodTest < ActiveSupport::TestCase
  context "Given context" do
    setup do
      create_stores
      create_employees
      create_pay_grades
      create_assignments
    end

    should "have terminate method that sets end_date to Date.current for current assignment" do
      assert @assign_ralph.end_date.nil?
      assert @assign_ralph.terminate
      @assign_ralph.reload
      assert_equal Date.current, @assign_ralph.end_date
    end

    should "have terminate return false when assignment already has end_date" do
      assert @assign_ed.end_date.present?
      deny @assign_ed.terminate
    end

    should "have terminate remove pending shifts when Shift is defined" do
      skip "Shift model required" unless Object.const_defined?("Shift")
      pending_shift = FactoryBot.create(:shift, assignment: @assign_ralph, date: Date.current, status: :pending)
      assert @assign_ralph.terminate
      deny Shift.exists?(pending_shift.id)
      @assign_ralph.reload
      assert_equal Date.current, @assign_ralph.end_date
    end
  end
end
