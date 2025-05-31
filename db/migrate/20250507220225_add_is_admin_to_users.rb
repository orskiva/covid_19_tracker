class AddIsAdminToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :is_admin, :boolean, :default => false

    User.create!(
        email: 'colm@example.com',
        password: 'password1',
        is_admin: true
    )
    puts "Created admin! email: colm@example.com, password: password1"
  end
end
