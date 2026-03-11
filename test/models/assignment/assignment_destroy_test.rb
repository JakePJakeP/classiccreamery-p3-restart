require 'test_helper'

class AssignmentDestroyTest < ActiveSupport::TestCase
  context "Given context" do
    setup do
      create_stores
      create_employees
      create_pay_grades
      create_assignments
    end

    teardown do
      [@assign_ed, @assign_ralph, @assign_cindy, @assign_ben, @promote_ben, @assign_kathryn].each do |a|
        a&.destroy if a && Assignment.exists?(a.id)
      end
      destroy_stores
    end

    should "allow destroy when assignment has no started or finished shifts" do
      assert @assign_ed.destroy
      deny Assignment.exists?(@assign_ed.id)
    end

    should "not allow destroy when assignment has a started or finished shift" do
      skip "Shift model required" unless Object.const_defined?("Shift")
      FactoryBot.create(:shift, assignment: @assign_ralph, date: 1.week.ago.to_date, status: :finished)
      deny @assign_ralph.destroy
      assert @assign_ralph.errors[:base].any? { |msg| msg.to_s.include?("cannot be deleted") }
      assert Assignment.exists?(@assign_ralph.id)
    end

    should "remove pending shifts when assignment is destroyed" do
      skip "Shift model required" unless Object.const_defined?("Shift")
      pending_shift = FactoryBot.create(:shift, assignment: @assign_cindy, date: Date.current, status: :pending)
      assert @assign_cindy.destroy
      deny Assignment.exists?(@assign_cindy.id)
      deny Shift.exists?(pending_shift.id)
    end
  end
end
