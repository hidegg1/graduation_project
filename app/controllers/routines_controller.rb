class RoutinesController < ApplicationController
  # ログインしていない人はログイン画面に移動させる
  before_action :authenticate_user!

  def show
    products = current_user.products.includes(:category, :care_purposes).order(:created_at)

    @morning_products       = products.morning.load
    @night_products         = products.night.load
    @weekly_products        = products.weekly.load
    @skin_condition_products = products.by_skin.load
  end
end
