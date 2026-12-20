class FavoritesController < ApplicationController

before_action :authenticate_user!


def create

@listing = Listing.find(params[:listing_id])

current_user.favorites.create(listing:@listing)


redirect_to @listing

end



def destroy

@favorite = current_user.favorites.find(params[:id])

@favorite.destroy


redirect_to listing_path(@favorite.listing)

end


end
