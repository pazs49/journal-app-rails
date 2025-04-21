class CategoriesController < ApplicationController
  before_action :authenticate_user!

  def create
    @category = current_user.categories.new(category_params)
    if @category.save
      @new_category = current_user.categories.new
      respond_to do |format|
        format.turbo_stream { flash.now[:notice] = "Category created successfully" }
      end
    else
      flash.now[:alert] = @category.errors.full_messages.join(', ')
      @new_category = @category
      respond_to do |format|
        format.turbo_stream
      end
    end
  end

  def update
    @category = current_user.categories.find(params[:id])
    if @category.update(category_params)
      respond_to do |format|
        format.turbo_stream { flash.now[:notice] = "Category updated successfully" }
      end
    else
      respond_to do |format|
        format.turbo_stream
      end
    end
  end

  def destroy
    @category = current_user.categories.find(params[:id])
    @category.destroy
    @categories = current_user.categories
    respond_to do |format|
      format.turbo_stream { flash.now[:alert] = "Category deleted successfully" }
    end
  end

  private
  def category_params
    params.require(:category).permit(:name, :description)
  end

end
