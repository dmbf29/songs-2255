class ReviewsController < ApplicationController
  before_action :set_song

  def new
    # already set from the before_action method
    # @song = Song.find(params[:song_id])
    @review = Review.new
  end

  def create
    # already set from the before_action method
    # @song = Song.find(params[:song_id])
    @review = Review.new(review_params)
    @review.song = @song
    if @review.save
      redirect_to song_path(@song)
    else
      # shows the form again
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_song
    @song = Song.find(params[:song_id])
  end

  def review_params
    params.require(:review).permit(:content)
  end
end
