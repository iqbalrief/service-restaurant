class MenuItemsController < ApplicationController
  before_action :set_menu_item, only: [:update, :destroy]
  before_action :set_restaurant, only: [:create, :index]

 def index
  per_page = params[:per_page].to_i
  per_page = 5 if per_page <= 0 || per_page > 50

  menu_items = @restaurant.menu_items

  if params[:category]
    menu_items = menu_items.where(category: params[:category])
  end

  menu_items = menu_items.page(params[:page]).per(per_page)

  render json: {
    data: menu_items,
    meta: {
      current_page: menu_items.current_page,
      total_pages: menu_items.total_pages,
      total_count: menu_items.total_count
    }
  }, status: :ok
end

  def create
    menu_item = @restaurant.menu_items.new(menu_item_params)

    if menu_item.save
      render json: menu_item, status: :created
    else
      render json: { errors: menu_item.errors.full_messages }, status: :bad_request
    end
  end

  def update
    if @menu_item.update(menu_item_params)
      render json: @menu_item, status: :ok
    else
      render json: { errors: @menu_item.errors.full_messages }, status: :bad_request
    end
  end

  def destroy
    @menu_item.destroy
    render json: { message: "Deleted successfully" }, status: :ok
  end

  private

  def set_menu_item
    @menu_item = MenuItem.find_by(id: params[:id])
    return if @menu_item

    render json: { error: "Menu item not found" }, status: :not_found
  end

  def set_restaurant
    @restaurant = Restaurant.find_by(id: params[:restaurant_id])
    return if @restaurant

    render json: { error: "Restaurant not found" }, status: :not_found
  end

  def menu_item_params
    params.require(:menu_item).permit(:name, :description, :price, :category, :is_available)
  end
end