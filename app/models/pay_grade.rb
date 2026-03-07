class PayGrade < ApplicationRecord
  include Activeable::InstanceMethods
  extend Activeable::ClassMethods

  # Relationships
  has_many :assignments
  has_many :pay_grade_rates if Object.const_defined?("PayGradeRate")

  # Scopes
  scope :alphabetical, -> { order(:level) }

  # Validations
  validates_presence_of :level
  validates_uniqueness_of :level, case_sensitive: false
  
  # Other Methods
  def current_rate
    return nil unless Object.const_defined?("PayGradeRate")
    pay_grade_rates.where("start_date <= ?", Date.current).where("end_date IS NULL OR end_date >= ?", Date.current).first
  end

  # Callbacks
  before_destroy :prevent_destroy

  private

  def prevent_destroy
      errors.add(:base, "Pay grades cannot be destroyed")
      throw(:abort)
  end
end
