require 'rails_helper'

RSpec.describe "Products", type: :request do
  describe "GET /new" do
    it "returns http success" do
      # ログインが必要な画面なので、先にログインした状態にする
      sign_in FactoryBot.create(:user)
      get "/products/new"
      expect(response).to have_http_status(:success)
    end
  end
end
