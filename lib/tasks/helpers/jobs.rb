module Tasks
  module Helpers
    module Jobs

      def create_jobs
        jobs = %w[Cashier Server Mopping Glacier Garbage\ removal Wipe\ tables]
        jobs.each do |j|
          job = Job.new
          job.name = j
          job.description = "Best job ever"
          job.active = true
          job.save!
        end
      end
    end
  end
end

module Populator
  Jobs = Tasks::Helpers::Jobs unless const_defined?(:Jobs)
end