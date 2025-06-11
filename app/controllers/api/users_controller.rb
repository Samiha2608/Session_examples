class Api::UsersController < ApplicationController
  def index
    users = User.all
    render json: users # uses UserSerializer automatically
  end
end
