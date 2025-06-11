class UsersController < ApplicationController
  def new
  end

  def create
    # user authentication
    if params[:username] == "admin"
      session[:user_id]=1
      flash[:notice] = "Successgully logged in!"
      redirect_to root_path
    else
      flash[:alert] = "Invalid username"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    flash[:notice] = "Logged out successfully!"
    redirect_to login_path
  end
end
