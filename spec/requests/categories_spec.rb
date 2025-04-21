require 'rails_helper'

RSpec.describe "Categories", type: :request do
  let(:user) { User.create!(nickname: "jenny", email: "test@example.com", password: "password") }
  before { sign_in user }

  describe "POST /categories" do
    it "creates a new category" do
      post "/categories", params: { category: { name: "Work" } }
      expect(response).to have_http_status(:created)
    end
  end
end