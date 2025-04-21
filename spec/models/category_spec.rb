require 'rails_helper'

RSpec.describe Category, type: :model do
  let(:user) { User.create!(nickname: "aga", email: "test@example.com", password: "password") }

  it "is valid with a name" do
    category = user.categories.new(name: "Work")
    expect(category).to be_valid
  end

  it "is invalid without a name" do
    category = user.categories.new(name: nil)
    expect(category).not_to be_valid
  end

  it "is invalid without a user" do
    category = Category.new(name: "Work")
    expect(category).not_to be_valid
  end
end
