require "rails_helper"

RSpec.describe "商品", type: :system do
  describe "登録" do
    it "登録した商品がルーティン画面の朝と夜の欄に表示される" do
      # 準備
      FactoryBot.create(:category, name: "化粧水")
      sign_in FactoryBot.create(:user)

      # 操作
      visit routine_path
      click_link "＋ 商品を追加"
      fill_in "商品名", with: "テスト化粧水"
      select "化粧水", from: "種類"
      click_button "登録する"

      # 確認
      expect(page).to have_content("商品を登録しました")
      within("#morning") { expect(page).to have_content("テスト化粧水") }
      within("#night") { expect(page).to have_content("テスト化粧水") }
    end

    it "商品名が未入力の場合、登録できない" do
      # 準備
      FactoryBot.create(:category, name: "化粧水")
      sign_in FactoryBot.create(:user)

      # 操作（商品名だけ入力しない）
      visit routine_path
      click_link "＋ 商品を追加"
      select "化粧水", from: "種類"
      click_button "登録する"

      # 確認
      expect(page).to have_content("商品名を入力してください")
      expect(page).to have_current_path(new_product_path)
    end

    it "使い方の初期値が「週◯回」の種類を選ぶと、週の回数が自動で入る" do
      # 準備
      FactoryBot.create(:category, :weekly, name: "パック")
      sign_in FactoryBot.create(:user)

      # 操作
      visit new_product_path
      select "パック", from: "種類"

      # 確認
      expect(page).to have_select("使い方", selected: "週◯回")
      expect(page).to have_select("週の回数", selected: "2回")
    end
  end
end
