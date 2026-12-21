require 'rails_helper'

RSpec.describe Category, type: :model do
  describe 'バリデーションチェック' do
    # 正常系：初期値がそろっていれば有効
    it '使い方が「毎日」で、週の回数が空なら有効であること' do
      category = FactoryBot.build(:category)
      expect(category).to be_valid
    end

    describe '週の回数（使い方が「週◯回」のときだけ必須）' do
      # 正常系：週◯回 + 回数あり
      it '使い方が「週◯回」で、週の回数があれば有効であること' do
        category = FactoryBot.build(:category, :weekly)
        expect(category).to be_valid
      end

      # 異常系：週◯回 なのに回数が空
      it '使い方が「週◯回」で、週の回数が空なら無効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: nil)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_weekly_count, :blank)).to be true
      end

      # 正常系：週◯回 以外なら回数は空でよい（if: :weekly? の条件が効いているか）
      it '使い方が「肌の調子に合わせて」なら、週の回数が空でも有効であること' do
        category = FactoryBot.build(:category, default_usage_pattern: :by_skin, default_weekly_count: nil)
        expect(category).to be_valid
      end
    end

    describe '週の回数の範囲（1〜6の整数）' do
      # 境界値：下限・上限ちょうどは有効
      it '週の回数が1なら有効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: 1)
        expect(category).to be_valid
      end

      it '週の回数が6なら有効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: 6)
        expect(category).to be_valid
      end

      # 境界値：範囲の1つ外は無効
      it '週の回数が0なら無効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: 0)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_weekly_count, :greater_than_or_equal_to)).to be true
      end

      it '週の回数が7なら無効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: 7)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_weekly_count, :less_than_or_equal_to)).to be true
      end

      # 異常系：整数でない
      it '週の回数が小数なら無効であること' do
        category = FactoryBot.build(:category, :weekly, default_weekly_count: 2.5)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_weekly_count, :not_an_integer)).to be true
      end
    end

    describe '使い方（enum）' do
      # 異常系：一覧にない値（validate: true で例外ではなくエラーになるか）
      it '使い方に一覧にない値を入れると無効であること' do
        category = FactoryBot.build(:category, default_usage_pattern: :monthly)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_usage_pattern, :inclusion)).to be true
      end
    end

    describe '朝・夜に使うか（true / false）' do
      # 正常系：false でも有効（presence ではなく inclusion にした理由の確認）
      it '朝・夜に使うかが false でも有効であること' do
        category = FactoryBot.build(:category, default_use_morning: false, default_use_night: false)
        expect(category).to be_valid
      end

      # 異常系：nil は無効
      it '朝に使うかが nil なら無効であること' do
        category = FactoryBot.build(:category, default_use_morning: nil)
        expect(category).to be_invalid
        expect(category.errors.of_kind?(:default_use_morning, :inclusion)).to be true
      end
    end
  end
end
