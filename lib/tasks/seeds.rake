namespace :seeds do
  desc "creates admin users"
  task create_admins: :environment do
    User.create!(
        email: 'colm@example.com',
        password: 'password1',
        is_admin: true
    )
  end
end
