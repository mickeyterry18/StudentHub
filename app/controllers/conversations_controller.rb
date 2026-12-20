class ConversationsController < ApplicationController

before_action :authenticate_user!


def create

@listing = Listing.find(params[:listing_id])

@conversation = Conversation.find_or_create_by(
buyer: current_user,
seller: @listing.user,
listing: @listing
)

redirect_to conversation_path(@conversation)

end



def show

@conversation = Conversation.find(params[:id])

end


end
