class Employee < ApplicationRecord
  include Validations
  include Activeable::InstanceMethods
  extend Activeable::ClassMethods
  include Deletions

  has_secure_password

  # Relationships
  has_many :assignments, dependent: :destroy
  has_many :stores, through: :assignments
  has_many :pay_grades, through: :assignments
  has_many :pay_grade_rates, through: :pay_grades
  has_many :shifts, through: :assignments if Object.const_defined?("Shift")

  # Enums
  enum :role, { employee: 1, manager: 2, admin: 3 }, scopes: false, default: :employee, suffix: true

  # Scopes
  scope :younger_than_18, -> { where('date_of_birth > ?', 18.years.ago.to_date) }
  scope :is_18_or_older,  -> { where('date_of_birth <= ?', 18.years.ago.to_date) }
  scope :regulars,        -> { where('role = ?', roles['employee']) }
  scope :managers,        -> { where('role = ?', roles['manager']) }
  scope :admins,          -> { where('role = ?', roles['admin']) }
  scope :alphabetical,    -> { order('last_name, first_name') }
  scope :search,          ->(term) { where('first_name LIKE ? OR last_name LIKE ?', "#{term}%", "#{term}%") }

  # Validations
  validates_presence_of :first_name, :last_name, :ssn, :date_of_birth, :phone, :role, :username
  validates_presence_of :password, on: :create
  validates_presence_of :password_confirmation, on: :create
  validates_confirmation_of :password, message: "does not match"
  validates_length_of :password, minimum: 4, message: "must be at least 4 characters long", allow_blank: true
  validates_date :date_of_birth, :on_or_before => lambda { 14.years.ago }, on_or_before_message: 'must be at least 14 years old'
  validates_format_of :phone, with: /\A(\d{10}|\(?\d{3}\)?[-. ]\d{3}[-.]\d{4})\z/, message: 'should be 10 digits (area code needed) and delimited with dashes only'
  validates_format_of :ssn, with: /\A\d{3}[- ]?\d{2}[- ]?\d{4}\z/, message: 'should be 9 digits and delimited with dashes only'
  validates_uniqueness_of :ssn
  validates_uniqueness_of :username, case_sensitive: false

  # Other methods
  def name
    "#{last_name}, #{first_name}"
  end
  
  def proper_name
    "#{first_name} #{last_name}"
  end

  def over_18?
    date_of_birth.to_date < 18.years.ago.to_date
  end

  def age
    return nil unless date_of_birth.present?
    now = Date.current
    now.year - date_of_birth.year - (date_of_birth.to_date.change(year: now.year) > now ? 1 : 0)
  end

  def current_assignment
    curr_assignment = self.assignments.current    
    return nil if curr_assignment.empty?
    curr_assignment.first   # return as a single object, not an array
  end

  def self.authenticate(username, password)
    employee = find_by(username: username)
    employee&.authenticate(password) || false
  end

  def current_pay_grade
    current_assignment&.pay_grade&.level
  end

  def pay_grade_on(date)
    assignments.for_date(date).first&.pay_grade&.level
  end

  def current_pay_rate
    current_assignment&.pay_grade&.current_rate&.rate
  end

  def pay_rate_on(date)
    assignment = assignments.for_date(date).first
    return nil unless assignment&.pay_grade
    rate_record = assignment.pay_grade.pay_grade_rates
      .where("start_date <= ?", date)
      .where("end_date IS NULL OR end_date >= ?", date)
      .order(start_date: :desc)
      .first
    rate_record&.rate
  end

  # Callbacks
  before_save -> { strip_nondigits_from(:phone) }
  before_save -> { strip_nondigits_from(:ssn) }
  before_destroy :allow_destroy_only_if_never_worked_shift

  private

  def allow_destroy_only_if_never_worked_shift
    if Object.const_defined?("Shift")
      assignment_ids = assignments.pluck(:id)
      worked_shift_exists = Shift.where(assignment_id: assignment_ids).where(status: [:started, :finished]).exists?
      if worked_shift_exists
        cannot_destroy_object
        return
      end
      Shift.where(assignment_id: assignment_ids, status: :pending).destroy_all
    end
    curr = current_assignment
    curr.update_column(:end_date, Date.current) if curr.present?
  end

end
