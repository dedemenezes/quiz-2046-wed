class SongsController < ApplicationController
  def search
    raise
    # @songs = Song.where(title: params[:query]) # where sempre retorna []
    @songs = Song.where(title: params[:name]) # where sempre retorna []
  end

  # READ | index && show
  def index
    @songs = Song.all
  end

  def show
    @song = Song.find(params[:id])
  end

  # CREATE TWO STEPS
  # 1. display the form
  def new
    @song = Song.new
  end

  # 2. Receive the form
  def create
    # raise
    # 1. Criar uma nova instancia,
    # utilizando as informações vindas do formulário
    @song = Song.new(song_params)
    # 2. Tenta salvar
    if @song.save
      # 2.1 Se salvar, redireciona para alguma página
      redirect_to song_path(@song) #=> /songs/897345
    else
      # 2.2 Se NÃO salvar, renderiza o formulário novamente
      render :new, status: :unprocessable_entity
    end
  end

  private

  def song_params
    params.require(:song).permit(:title, :year)
  end
end
