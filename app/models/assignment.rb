class Assignment < ApplicationRecord
  include Validations
  include Deletions

  # Relationships
  belongs_to :store
  belongs_to :employee
  belongs_to :pay_grade
  has_many :shifts if Object.const_defined?("Shift")

  # Scopes
  scope :current,       -> { where('end_date IS NULL') }
  scope :past,          -> { where('end_date IS NOT NULL') }
  scope :by_store,      -> { joins(:store).order('name') }
  scope :by_employee,   -> { joins(:employee).order('last_name, first_name') }
  scope :chronological, -> { order(Arel.sql('start_date DESC, end_date IS NOT NULL, end_date DESC')) }
  scope :for_store,     ->(store) { where("store_id = ?", store.id) }
  scope :for_employee,  ->(employee) { where("employee_id = ?", employee.id) }
  scope :for_role,      ->(role) { joins(:employee).where("role = ?", Employee.roles[role]) }
  scope :for_date,      ->(date) { where("start_date <= ? AND (end_date > ? OR end_date IS NULL)", date, date) }
  scope :for_pay_grade, ->(pay_grade) { where("pay_grade_id = ?", pay_grade.id) }

  # Validations
  validates_presence_of :store_id, :employee_id, :pay_grade_id, :start_date
  validates_date :start_date, on_or_before: ->{ Date.current }, on_or_before_message: "cannot be in the future"
  validates_date :end_date, after: :start_date, on_or_before: ->{ Date.current }, allow_blank: true
  validate ->{ is_active_in_system(:employee) }
  validate ->{ is_active_in_system(:store) }
  validate ->{ is_active_in_system(:pay_grade) }


  # Callbacks
  before_create :end_previous_assignment
  before_destroy :allow_destroy_only_if_no_worked_shifts

  # Sets end_date to Date.current and removes pending shifts (FAQ #9: only terminate when appropriate)
  def terminate
    return false unless end_date.nil?
    if Object.const_defined?("Shift")
      shifts.where(status: :pending).destroy_all
    end
    update_column(:end_date, Date.current)
  end

  private

  def allow_destroy_only_if_no_worked_shifts
    return true unless Object.const_defined?("Shift")
    if Shift.where(assignment_id: id).where(status: [:started, :finished]).exists?
      cannot_destroy_object
      return
    end
    Shift.where(assignment_id: id, status: :pending).destroy_all
  end

  def end_previous_assignment
    curr = Employee.find(self.employee_id).current_assignment
    return true if curr.nil?
    return true unless curr.end_date.nil?
    curr.update_column(:end_date, self.start_date.to_date)
  end
end
