FactoryBot.define do
  factory :pay_grade_rate do
    pay_grade { nil }
    rate { "9.99" }
    start_date { "2026-03-07" }
    end_date { "2026-03-07" }
  end
end
