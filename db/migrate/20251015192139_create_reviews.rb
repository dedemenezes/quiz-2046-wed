class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.string :content
      t.references :song, null: false, foreign_key: true # song_id

      t.timestamps
    end
  end
end
