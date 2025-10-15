class Review < ApplicationRecord
  belongs_to :song # cria um metodo chamado song, leia/atribua
  validates :content, presence: true
end
