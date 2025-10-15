class ReviewsController < ApplicationController
  def new
    @review = Review.new
    # achar a song correta
    @song = Song.find(params[:song_id])
  end

  def create
    @review = Review.new(review_params)
    # achar a song
    @song = Song.find(params[:song_id])
    # atribuir a song ao review
    @review.song = @song # instancia de song
    if @review.save
      redirect_to song_path(@song)
    else
      render :new, status: :unprocessable
    end
  end

  private

  def review_params
    params.require(:review).permit(:content)
  end
end
