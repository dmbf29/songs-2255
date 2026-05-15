class SongsController < ApplicationController
  # /search?query=thriller
  def search
    # super simple way
    # @songs = Song.where(title: params[:query])
    # reg way
    @songs = Song.where("title ILIKE ?", "%#{params[:query]}%")
  end

  # /songs/named/thriller
  def search_two
    # super simple way
    # @songs = Song.where(title: params[:name])
    # reg way
    @songs = Song.where("title ILIKE ?", "%#{params[:name]}%")
  end

  def index
    @songs = Song.all
  end

  def show
    @song = Song.find(params[:id])
  end

  def new
    @song = Song.new
  end

  def create
    @song = Song.new(song_params)
    if @song.save
      redirect_to song_path(@song)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @song = Song.find(params[:id])
  end

  private

  def song_params
    params.require(:song).permit(:title, :category, :year)
  end
end
