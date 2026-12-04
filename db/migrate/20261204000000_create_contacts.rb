class CreateContacts < ActiveRecord::Migration[8.0]
  def change
    create_table :contacts do |t|
      t.string :nombre, null: false, limit: 120
      t.string :correo, null: false, limit: 200
      t.string :telefono, limit: 30
      t.text :mensaje, null: false
      t.jsonb :materiales, null: false, default: []
      t.string :submission_key, null: false
      t.string :request_digest, null: false
      t.string :delivery_status, null: false, default: "pending"
      t.string :delivery_error
      t.datetime :delivery_attempted_at
      t.datetime :smtp_accepted_at
      t.timestamps
    end
    add_index :contacts, :submission_key, unique: true
    add_index :contacts, [:created_at, :id]
    add_check_constraint :contacts, "delivery_status IN ('pending', 'sending', 'sent', 'failed', 'uncertain')", name: "contacts_delivery_status"
  end
end
