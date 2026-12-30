module ProductsHelper
  # 使う時間の表示（例：「朝」「夜」「朝・夜」）
  def usage_time_text(product)
    %i[use_morning use_night]
      .select { |attribute| product.public_send(attribute) }
      .map { |attribute| Product.human_attribute_name(attribute) }
      .join("・")
  end

  # ルーティン画面で、その商品が入っている欄の id（routines/show.html.erb の section の id と揃える）
  # 朝と夜の両方に使う商品は、今は朝の欄にする（時刻で分けるのは、朝と夜の境目の時刻を決めてから）
  def routine_section_id(product)
    return "weekly" if product.weekly?
    return "condition" if product.by_skin?

    product.use_morning? ? "morning" : "night"
  end
end
