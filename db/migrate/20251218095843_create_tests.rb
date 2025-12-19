class CreateTests < ActiveRecord::Migration[8.1]
  def change
    create_table :tests do |t|
      t.references :task, null: false, foreign_key: true
      t.text :code
      t.text :expected_output

      t.timestamps
    end
  end
end
