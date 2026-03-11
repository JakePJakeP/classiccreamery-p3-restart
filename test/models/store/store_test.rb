require 'test_helper'

class StoreTest < ActiveSupport::TestCase

  # Matchers
  should have_many(:assignments)
  should have_many(:employees).through(:assignments)
  should have_many(:pay_grades).through(:assignments)
  should have_many(:pay_grade_rates).through(:pay_grades)
  should have_many(:shifts).through(:assignments) if Object.const_defined?("Shift")

  # Test basic validations
  should validate_presence_of(:name)
  should validate_presence_of(:street)
  should validate_presence_of(:city)
  should validate_presence_of(:zip)
  should validate_presence_of(:phone)
  should validate_uniqueness_of(:name).case_insensitive()

  # tests for zip
  should allow_value("15213").for(:zip)
  should_not allow_value("bad").for(:zip)
  should_not allow_value("1512").for(:zip)
  should_not allow_value("152134").for(:zip)
  should_not allow_value("15213-0983").for(:zip)
  # tests for state
  should allow_value("OH").for(:state)
  should allow_value("PA").for(:state)
  should allow_value("WV").for(:state)
  should_not allow_value(nil).for(:state)
  should_not allow_value("bad").for(:state)
  should_not allow_value("NY").for(:state)
  should_not allow_value(10).for(:state)
  should_not allow_value("CA").for(:state)
  # tests for phone
  should allow_value("4122683259").for(:phone)
  should allow_value("412-268-3259").for(:phone)
  should allow_value("412.268.3259").for(:phone)
  should allow_value("(412) 268-3259").for(:phone)
  should_not allow_value(nil).for(:phone)
  should_not allow_value("2683259").for(:phone)
  should_not allow_value("14122683259").for(:phone)
  should_not allow_value("4122683259x224").for(:phone)
  should_not allow_value("800-EAT-FOOD").for(:phone)
  should_not allow_value("412/268/3259").for(:phone)
  should_not allow_value("412-2683-259").for(:phone)

  context "Given context" do
    setup do
      create_stores
    end

    # Spec: not be associated with Monty Python in any way
    should "not be associated with Monty Python" do
      Store.find_each do |store|
        deny store.name.to_s.downcase.include?("monty"), "Store #{store.name} should not reference Monty Python"
        deny store.name.to_s.downcase.include?("python"), "Store #{store.name} should not reference Monty Python"
      end
    end
  end
end
