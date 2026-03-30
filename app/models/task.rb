class Task < ApplicationRecord
	enum :status, {
		pending: "pending",
		in_progress: "in_progress",
		completed: "completed"
	}

	enum :priority, {
		low: 1,
		medium: 2,
		high: 3
	}

	validates :title, presence: true

	after_initialize do
		self.status ||= "pending"
		self.priority ||= "medium"
	end
end
