require 'test_helper'

class EmployeeTest < ActiveSupport::TestCase
  # Matchers
  should have_many(:assignments)
  should have_many(:stores).through(:assignments)
  should have_many(:pay_grades).through(:assignments)
  should have_many(:pay_grade_rates).through(:pay_grades)

  # Test basic validations
  should validate_presence_of(:first_name)
  should validate_presence_of(:last_name)
  should validate_presence_of(:ssn)
  should validate_presence_of(:date_of_birth)
  should validate_presence_of(:phone)
  should validate_presence_of(:role)
  should validate_presence_of(:username)
  should validate_presence_of(:password).on(:create)
  should validate_presence_of(:password_confirmation).on(:create)
  should validate_confirmation_of(:password)
  should validate_uniqueness_of(:username).case_insensitive
  # tests for password length
  should allow_value("abcd").for(:password)
  should allow_value("password").for(:password)
  should_not allow_value("abc").for(:password)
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
  # tests for ssn
  should allow_value("123456789").for(:ssn)
  should_not allow_value("12345678").for(:ssn)
  should_not allow_value("1234567890").for(:ssn)
  should_not allow_value("bad").for(:ssn)
  should_not allow_value(nil).for(:ssn)
  # test date_of_birth
  should allow_value(17.years.ago.to_date).for(:date_of_birth)
  should allow_value(15.years.ago.to_date).for(:date_of_birth)
  should allow_value(14.years.ago.to_date).for(:date_of_birth)
  should_not allow_value(13.years.ago).for(:date_of_birth)
  should_not allow_value("bad").for(:date_of_birth)
  should_not allow_value(nil).for(:date_of_birth)
  # tests for role
  should allow_value("admin").for(:role)
  should allow_value("manager").for(:role)
  should allow_value("employee").for(:role)
  should_not allow_value("").for(:role)
  should_not allow_value(nil).for(:role)
  
  # Context
  context "Given context" do
    setup do 
      create_employees
    end
    
    teardown do
      # destroy_employees
    end

    # a manual test employees must have unique ssn (could have used a matcher...)
    should "force employees to have unique ssn" do
      repeat_ssn = FactoryBot.build(:employee, first_name: "Steve", last_name: "Crawford", username: "steve", ssn: "084359822")
      deny repeat_ssn.valid?
    end

    should "force employees to have unique username (case insensitive)" do
      repeat_username = FactoryBot.build(:employee, first_name: "Alice", last_name: "Smith", username: "alex")
      deny repeat_username.valid?
    end

  end
end
