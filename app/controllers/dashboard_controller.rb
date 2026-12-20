class DashboardController < ApplicationController

  before_action :authenticate_user!

  def index

    @my_listings = current_user.listings

    @favorites = current_user.favorite_listings

  end

end