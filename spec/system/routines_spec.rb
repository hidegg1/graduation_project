require "rails_helper"

RSpec.describe "ルーティン画面", type: :system do
  it "未ログインの場合、ログイン画面に移動する" do
    visit routine_path
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("ログインもしくはアカウント登録してください。")
  end
end
