require 'test_helper'

class StoreMethodTest < ActiveSupport::TestCase

  # Context
  context "Given context" do
    setup do 
      create_stores
    end
    
    teardown do
      # destroy_stores
    end

    # test 'make_active' method
    should "have a make_active method" do
      deny @hazelwood.active
      @hazelwood.make_active
      @hazelwood.reload
      assert @hazelwood.active
    end

    # test 'make_inactive' method
    should "have a make_inactive method" do
      assert @cmu.active
      @cmu.make_inactive
      @cmu.reload
      deny @cmu.active
    end

  end
end
