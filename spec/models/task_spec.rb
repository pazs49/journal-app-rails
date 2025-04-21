require 'rails_helper'

RSpec.describe Task, type: :model do
  let(:user) { User.create!(nickname: "aga", email: "test@example.com", password: "password") }

  it "is valid with a name" do
    category = user.categories.new(name: "Work")
    task = category.tasks.new(name: "Task 1", due_date: Date.today, done: false)
    expect(task).to be_valid
  end

  it "is invalid without a name" do
    category = user.categories.new(name: "Work")
    task = category.tasks.new(name: nil, due_date: Date.today, done: false)
    expect(task).not_to be_valid
  end
end
