require 'rails_helper'

RSpec.describe CarePurpose, type: :model do
  describe 'バリデーションチェック' do
    # 正常系：全部の項目がそろっていれば有効
    it '入力値が問題無ければ有効であること' do
      carePurpose = FactoryBot.build(:care_purpose)
      expect(carePurpose).to be_valid
    end

    # 異常系：重複チェック
    it '使う目的の名前 の重複の場合エラーになること' do
      FactoryBot.create(:care_purpose, name: '保湿')
      carePurpose = FactoryBot.build(:care_purpose, name: '保湿')
      expect(carePurpose).to be_invalid
      expect(carePurpose.errors.of_kind?(:name, :taken)).to be true
    end

    # 異常系：必須チェック
    it '使う目的の名前 のnilの場合エラーになること' do
      carePurpose = FactoryBot.build(:care_purpose, name: nil)
      expect(carePurpose).to be_invalid
      expect(carePurpose.errors.of_kind?(:name, :blank)).to be true
    end
  end
end
