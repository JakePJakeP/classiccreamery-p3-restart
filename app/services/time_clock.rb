class TimeClock
  attr_reader :shift

  def initialize(shift)
    @shift = shift
  end

  def start_shift_at(time = nil)
    return false unless shift.pending?

    shift.update!(
      status: :started,
      start_time: time || Time.current
    )
    true
  end

  def end_shift_at(time = nil)
    return false unless shift.started?

    shift.update!(
      status: :finished,
      end_time: time || Time.current
    )
    true
  end
end
