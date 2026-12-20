class ListingsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  # GET /listings or /listings.json
  def index

  @listings = Listing.all

  if params[:query].present?
    @listings = @listings.where(
      "title ILIKE ? OR description ILIKE ? OR category ILIKE ?",
      "%#{params[:query]}%",
      "%#{params[:query]}%",
      "%#{params[:query]}%"
    )
  end


  if params[:category].present?
    @listings = @listings.where(category: params[:category])
  end

end

  # GET /listings/1 or /listings/1.json
  def show
    @listing = Listing.find(params[:id])
  end

  # GET /listings/new
  def new
    @listing = Listing.new
  end

  # GET /listings/1/edit
  def edit
  end

  # POST /listings or /listings.json
  def create
    @listing = current_user.listings.build(listing_params)

    respond_to do |format|
      if @listing.save
        format.html { redirect_to @listing, notice: "Listing was successfully created." }
        format.json { render :show, status: :created, location: @listing }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @listing.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /listings/1 or /listings/1.json
  def update
    respond_to do |format|
      if @listing.update(listing_params)
        format.html { redirect_to @listing, notice: "Listing was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @listing }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @listing.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /listings/1 or /listings/1.json
  def destroy
    @listing.destroy!

    respond_to do |format|
      format.html { redirect_to listings_path, notice: "Listing was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_listing
      @listing = Listing.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
def listing_params
  params.expect(listing: [
    :title,
    :price,
    :description,
    :category,
    :location,
    :status,
    images: []
  ])
end
def search
  if params[:query].present?
    @listings = Listing.where(
      "title ILIKE ? OR description ILIKE ? OR category ILIKE ?",
      "%#{params[:query]}%",
      "%#{params[:query]}%",
      "%#{params[:query]}%"
    )
  else
    @listings = []
  end
end
end
