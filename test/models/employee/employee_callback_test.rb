require 'test_helper'

class EmployeeCallbackTest < ActiveSupport::TestCase

  # Context
  context "Given context" do
    setup do 
      create_employees
    end
    
    teardown do
      # destroy_employees
    end

    # test the callback is working 'reformat_ssn'
    should "shows that Cindy's ssn is stripped of non-digits" do
      assert_equal "084359822", @cindy.ssn
    end
    
    # test the callback is working 'reformat_phone'
    should "shows that Ben's phone is stripped of non-digits" do
      assert_equal "4122682323", @ben.phone
    end

  end
end
