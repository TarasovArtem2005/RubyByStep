class CreateSolutions < ActiveRecord::Migration[8.1]
  def change
    create_table :solutions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :task, null: false, foreign_key: true
      t.boolean :passed

      t.timestamps
    end
  end
end
