class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: [ :show, :edit, :update, :favorites ]
  before_action :require_correct_user, only: [ :show, :edit, :update, :favorites ]

  def show
    @recent_reservations = @user.reservations.includes(:restaurant).limit(5)
    @favorite_restaurants = @user.favorite_restaurants.limit(6)
    @recent_reviews = @user.reviews.includes(:restaurant).recent.limit(5)
  end

  def edit
  end

  def update
    if @user.update(user_params)
      flash[:success] = t("users.updated_successfully")
      redirect_to user_path(@user)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def favorites
    @favorite_restaurants = @user.favorite_restaurants
                                 .includes(:reviews, images_attachments: :blob)
                                 .page(params[:page]).per(12)
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def require_correct_user
    unless @user == current_user
      flash[:alert] = t("users.access_denied")
      redirect_to root_path
    end
  end

  def user_params
    params.require(:user).permit(:name, :phone, :preferred_language)
  end
end
