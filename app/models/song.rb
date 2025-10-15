class Song < ApplicationRecord
  # validates :nome_da_coluna, nome_da_validacao: {:valor}
  validates :title, presence: true
  validates :year, presence: true
  has_many :reviews, dependent: :destroy # cria um metodo chamado reviews, leia/atribua
end
