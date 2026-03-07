FactoryBot.define do
  factory :shift do
    assignment { nil }
    date { "2026-03-07" }
    start_time { "2026-03-07 10:18:47" }
    end_time { "2026-03-07 10:18:47" }
    notes { "MyText" }
    status { 1 }
  end
end
