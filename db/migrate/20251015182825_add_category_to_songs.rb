class AddCategoryToSongs < ActiveRecord::Migration[8.0]
  def change
    add_column :songs, :category, :string
  end
end
