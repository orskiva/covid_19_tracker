# README

### Native Setup
This application was built using:
  - Ruby 3.4.3 ([installation instructions](https://www.ruby-lang.org/en/documentation/installation/))
  - Rails 8.0.2 ([installation instructions](https://guides.rubyonrails.org/install_ruby_on_rails.html))

Once these are setup on your machine, start the app as follows:
- Navigate to the application root directory (`cd ./covid_app`)
- Install dependencies (`bundle install`)
- Create the database (`rails db:create`)
- Run migrations (`rails db:migrate`)

Now the application can be run as follows:
- rails server

The migration contains seed data, you can log in as an admin with credentials: colm@example.com/password1, or sign up as a regular user via the UI.

### Running via Docker Image

* ...
