class ProductsController < ApplicationController
  before_action :authenticate_user!
  # フォームの選択肢（種類・使う目的）。create で保存に失敗して render :new するときにも必要なので、両方で読み込む
  before_action :set_form_options, only: %i[new create]

  def new
    @product = Product.new
  end

  def create
    @product = current_user.products.build(product_params)
    if @product.save
      redirect_to routine_path, notice: "商品を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 自分の商品の中から探す（他人の商品のIDなら見つからず、404になる）
  def show
    @product = current_user.products.find(params[:id])
  end

  private

  def product_params
    params.require(:product).permit(:name, :category_id, :usage_pattern, :use_morning, :use_night,
                                    :weekly_count, :ingredients, :memo, :reference_url, :started_on,
                                    care_purpose_ids: [])
  end

  def set_form_options
    @categories = Category.order(:id)
    @care_purposes = CarePurpose.order(:id)
  end
end
