require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'バリデーションチェック' do
    # 正常系：全部そろっていれば有効
    it 'メールアドレスとパスワードがあれば有効であること' do
      user = FactoryBot.build(:user)
      expect(user).to be_valid
    end

    # 異常系：メールアドレスが空
    it 'メールアドレスがない場合は無効であること' do
      user = FactoryBot.build(:user, email: nil)
      expect(user).to be_invalid
      expect(user.errors.of_kind?(:email, :blank)).to be true
    end

    # 異常系:パスワードが空
    it 'パスワードがない場合は無効であること' do
      user = FactoryBot.build(:user, password: nil, password_confirmation: nil)
      expect(user).to be_invalid
      expect(user.errors.of_kind?(:password, :blank)).to be true
    end
    
    # 異常系：メールアドレスの重複
    it 'メールアドレスが重複している場合は無効であること' do
      FactoryBot.create(:user, email: 'test@example.com')
      user = FactoryBot.build(:user, email: 'test@example.com')
      expect(user).to be_invalid
      expect(user.errors.of_kind?(:email, :taken)).to be true
    end
  end
end
