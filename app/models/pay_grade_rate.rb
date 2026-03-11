class PayGradeRate < ApplicationRecord
  include Validations

  belongs_to :pay_grade

  validates_numericality_of :rate, greater_than: 0
  validates_presence_of :pay_grade_id, :start_date
  validate -> { is_active_in_system(:pay_grade) }

  scope :current, -> {
    where("start_date <= ?", Date.current)
      .where("end_date IS NULL OR end_date >= ?", Date.current)
  }
  scope :chronological, -> { order(:start_date) }
  scope :for_pay_grade, ->(pg) { where(pay_grade_id: pg.id) }
  scope :for_date, ->(d) {
    where("start_date <= ?", d).where("end_date IS NULL OR end_date >= ?", d)
  }

  before_create :end_current_rate_for_pay_grade
  before_destroy :prevent_destroy

  private

  def end_current_rate_for_pay_grade
    current = pay_grade.pay_grade_rates
      .where("start_date <= ?", Date.current)
      .where("end_date IS NULL OR end_date >= ?", Date.current)
      .order(start_date: :desc)
      .first
    current&.update_column(:end_date, Date.current)
  end

  def prevent_destroy
    errors.add(:base, "Pay grade rates cannot be destroyed")
    throw(:abort)
  end
end
