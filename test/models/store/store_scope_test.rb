require 'test_helper'

class StoreScopeTest < ActiveSupport::TestCase

  # Context
  context "Given context" do
    setup do 
      create_stores
    end
    
    teardown do
      # destroy_stores
    end

    # test the scope 'active'
    should "have all active stores accounted for" do
      assert_equal 2, Store.active.size 
      deny Store.active.include?(@hazelwood)
      assert_equal [@cmu,@oakland], Store.active.sort_by{|store| store.name}
    end

    # test the scope 'inactive'
    should "have all inactive stores accounted for" do
      assert_equal 1, Store.inactive.size 
      deny Store.inactive.include?(@cmu)
      assert_equal [@hazelwood], Store.inactive
    end

    # test scope alphabetical
    should "list stores alphabetically" do
      assert_equal [@cmu, @hazelwood, @oakland], Store.alphabetical
    end

  end
end
