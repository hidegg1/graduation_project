class RoutinesController < ApplicationController
  # ログインしていない人はログイン画面に移動させる
  before_action :authenticate_user!

  def show
  end
end
