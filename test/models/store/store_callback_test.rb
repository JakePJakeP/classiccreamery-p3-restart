require 'test_helper'

class StoreCallbackTest < ActiveSupport::TestCase

  # Context
  context "Given context" do
    setup do 
      create_stores
    end
    
    teardown do
      # destroy_stores
    end

    # test the callback is working 'reformat_phone'
    should "shows that Oakland's phone is stripped of non-digits" do
      assert_equal "4122688211", @oakland.phone
    end

    should "not allow store to be destroyed" do
      deny @oakland.destroy
      assert @oakland.errors.added?(:base, "Stores cannot be destroyed")
      assert Store.exists?(@oakland.id)
    end
  end
end
