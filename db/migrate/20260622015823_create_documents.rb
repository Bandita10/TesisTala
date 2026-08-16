class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :user, null: false, foreign_key: true
      t.references :client, null: false, foreign_key: true
      t.string :status
      t.boolean :outlier_detected
      t.string :file_path
      t.string :client_id_ext
      t.string :loan_id_ext

      t.timestamps
    end
  end
end
