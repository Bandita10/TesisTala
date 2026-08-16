class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :unique_id
      t.string :country

      t.timestamps
    end
  end
end
