class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  private

  # Deviseのログイン後の移動先を上書きする（新規登録後も、Devise内部でこのメソッドが呼ばれる）
  # stored_location_for：ログインが必要なページを開いてログイン画面に飛ばされた場合、元のページに戻す
  def after_sign_in_path_for(resource)
    stored_location_for(resource) || routine_path
  end
end
