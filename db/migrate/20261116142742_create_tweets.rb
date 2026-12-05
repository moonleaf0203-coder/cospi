class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :title
      t.string :element
      t.text :about
      t.string :image
      t.string :character_name

      t.timestamps
    end
  end
end
