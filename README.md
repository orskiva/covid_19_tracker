# README

### Native Setup
This application was built using:
  - Ruby 3.4.3 ([installation instructions](https://www.ruby-lang.org/en/documentation/installation/))
  - Rails 8.0.2 ([installation instructions](https://guides.rubyonrails.org/install_ruby_on_rails.html))

The application uses a MySQL database, and expects a database running on localhost with the following credentials to connect:
```
  username: root
  password: password1
```
These can be edited in `database.yml` if your local MySql differs.

Once these are setup on your machine, start the app as follows:
- Navigate to the application root directory (`cd ./covid_app`)
- Install dependencies (`bundle install`)
- Create the database (`rails db:create`)
- Run migrations (`rails db:migrate`)
- Seed the database (`rails db:migrate`) - this creates 1 admin user and >11,000 CovidStat records (Some are skipped due to incomplete data entries in the data source, but >11k are created)

Now the application can be run as follows:
- `rails server`

The seed script populates the database, you can log in as an admin with credentials: colm@example.com/password1, or sign up as a regular user via the UI.

You should now be able to visit the application running locally at localhost:3000


## App Description
- ### Homepage (unauthenticated):
When a user first visits the application, they are shown a homepage with a prompt to sign in/sign up. This can be done via the links in the navbar.
![alt text](screenshots/homepage_unauth.png "Homepage unauth")

- ### Create Account
The user can create an account here
![alt text](screenshots/signup.png "Create account")

- ### Homepage (authenticated):
Once logged in, the user can see 3 graphs powered by covid_stat data fetched from the API (endpoints in `graphs_controller.rb`)

![alt text](screenshots/homepage_auth.png "Homepage auth")

- ### Stats Page (Admin Only):
If the logged in user is an admin, they have an additional option in the navbar (admin actions). They can click this link to visit the admin page. This page is only available to admins. And displays a detailed table with all CovidStats in the database. The table is paginated, and also features edit/delete/create options (CRUD). 
![alt text](screenshots/admin_page.png "Admin Stats Page") 

- ### Authorization Error (For non admins):
If a non-admin or non-authenticated user tries to visit the admin page by manually typing the URL, they receive the following error:
![alt text](screenshots/protected.png "Protected Page")

- ### Update/Create Stats (Admin Only):
An admin can update or create a stat using the form as follows. Once created, the new stat can be seen by visiting the last page of the paginated table.
![alt text](screenshots/create_stat.png "Update Stats Page")