require "rails_helper"

RSpec.describe "商品", type: :system do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "登録" do
    it "登録した商品がルーティン画面の朝と夜の欄に表示される" do
      # 準備
      create(:category, name: "化粧水")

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
      create(:category, name: "化粧水")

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
      create(:category, :weekly, name: "パック")

      # 操作
      visit new_product_path
      select "パック", from: "種類"

      # 確認
      expect(page).to have_select("使い方", selected: "週◯回")
      expect(page).to have_select("週の回数", selected: "2回")
    end
  end

  describe "商品詳細" do
    context "使い方：毎日、使う時間の入力の場合" do
      before do
        # 準備
        create(:category, name: "化粧水")
        create(:care_purpose, name: "保湿")

        # 操作（全ての項目を入力して登録し、ルーティン画面から詳細画面を開く）
        visit routine_path
        click_link "＋ 商品を追加"
        fill_in "商品名", with: "テスト化粧水"
        select "化粧水", from: "種類" # 使い方「毎日」と、朝・夜のチェックが自動で入る
        check "保湿", allow_label_click: true
        fill_in "成分（任意）", with: "ナイアシンアミド"
        fill_in "参考にした投稿のURL（任意）", with: "https://example.com/posts/1"
        fill_in "使い始めた日（任意）", with: Date.new(2026, 12, 1)
        fill_in "メモ（任意）", with: "テストメモ"
        click_button "登録する"

        # 朝と夜の両方に同じ商品が出るので、朝の欄に絞ってクリックする
        within("#morning") { click_link "テスト化粧水" }
      end

      # aggregate_failures：途中の確認が失敗しても最後まで実行し、失敗した項目をまとめて表示する
      it "全ての入力値が正しく表示されてること", :aggregate_failures do
        # 確認
        expect(page).to have_css("h1", text: "テスト化粧水")
        expect(page).to have_current_path(product_path(user.products.last))

        within("dl") do
          expect(page).to have_content("種類\n化粧水")
          expect(page).to have_content("使い方\n毎日")
          expect(page).to have_content("使う時間\n朝・夜")
          expect(page).to have_content("使う目的\n保湿")
          expect(page).to have_content("成分\nナイアシンアミド")
          expect(page).to have_link("https://example.com/posts/1", href: "https://example.com/posts/1")
          expect(page).to have_content("使い始めた日\n#{I18n.l(Date.new(2026, 12, 1))}")
          expect(page).to have_content("メモ\nテストメモ")
        end
      end
    end

    context "使い方：週◯回、週の回数の入力の場合" do
      before do
        # 準備
        create(:category, name: "パック")
        create(:care_purpose, name: "保湿")
        create(:care_purpose, name: "赤み") # 選ばない目的（詳細画面に出ないことを確認する）

        # 操作（全ての項目を入力して登録し、ルーティン画面から詳細画面を開く）
        visit routine_path
        click_link "＋ 商品を追加"
        fill_in "商品名", with: "CICAパック"
        select "パック", from: "種類"
        select "週◯回", from: "使い方" # 「週の回数」の欄が表示される
        select "3回", from: "週の回数"
        check "保湿", allow_label_click: true
        check "赤み", allow_label_click: true
        fill_in "成分（任意）", with: "ナイアシンアミド"
        fill_in "参考にした投稿のURL（任意）", with: "https://example.com/posts/1"
        fill_in "使い始めた日（任意）", with: Date.new(2026, 12, 1)
        fill_in "メモ（任意）", with: "テストメモ"
        click_button "登録する"

        # 「週◯回」の商品は、週◯回の欄に出る
        within("#weekly") { click_link "CICAパック" }
      end

      it "全ての入力値が正しく表示されてること", :aggregate_failures do
        # 確認
        expect(page).to have_css("h1", text: "CICAパック")
        expect(page).to have_current_path(product_path(user.products.last))

        within("dl") do
          expect(page).to have_content("種類\nパック")
          expect(page).to have_content("使い方\n週◯回")
          expect(page).to have_content("週の回数\n3回")
          expect(page).to have_no_content("使う時間") # 「毎日」のときだけ出る行
          expect(page).to have_content("使う目的\n保湿")
          expect(page).to have_content("赤み")
          expect(page).to have_content("成分\nナイアシンアミド")
          expect(page).to have_link("https://example.com/posts/1", href: "https://example.com/posts/1")
          expect(page).to have_content("使い始めた日\n#{I18n.l(Date.new(2026, 12, 1))}")
          expect(page).to have_content("メモ\nテストメモ")
        end
      end
    end
  end

  describe "編集" do
    # 編集の対象になる商品。登録画面の操作は「登録」でテスト済みなので、DBに直接作る
    let!(:product) do
      user.products.create!(name: "テスト化粧水", category: create(:category, name: "化粧水"),
                            usage_pattern: :daily, use_morning: true, memo: "変更前のメモ")
    end

    it "変更した内容が詳細画面に表示され、変更していない項目はそのまま残る", :aggregate_failures do
      # 操作
      visit product_path(product)
      click_link "編集する"
      fill_in "商品名", with: "変更後の化粧水"
      fill_in "メモ（任意）", with: "変更後のメモ"
      click_button "更新する"

      # 確認
      expect(page).to have_content("商品を更新しました")
      expect(page).to have_current_path(product_path(product))
      expect(page).to have_css("h1", text: "変更後の化粧水")
      within("dl") do
        expect(page).to have_content("メモ\n変更後のメモ")
        expect(page).to have_content("種類\n化粧水")
        expect(page).to have_content("使う時間\n朝")
      end
    end

    it "商品名を空にした場合、更新できない", :aggregate_failures do
      # 操作
      visit edit_product_path(product)
      fill_in "商品名", with: ""
      click_button "更新する"

      # 確認
      expect(page).to have_content("商品名を入力してください")
      expect(product.reload.name).to eq("テスト化粧水") # DBの値が変わっていないこと
    end
  end

  describe "削除" do
    let!(:product) do
      user.products.create!(name: "テスト化粧水", category: create(:category, name: "化粧水"),
                            usage_pattern: :daily, use_morning: true)
    end

    it "確認ダイアログでOKを押すと、商品が削除されてルーティン画面に表示されなくなる", :aggregate_failures do
      # 操作
      visit product_path(product)
      accept_confirm("「テスト化粧水」を削除しますか？") { click_button "削除する" }

      # 確認
      expect(page).to have_content("商品を削除しました")
      expect(page).to have_current_path(routine_path)
      within("#morning") { expect(page).to have_no_content("テスト化粧水") }
      expect(Product.exists?(product.id)).to be(false) # DBからも消えていること
    end
  end
end
