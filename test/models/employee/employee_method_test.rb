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

  end
end
