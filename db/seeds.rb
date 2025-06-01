# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding database..."

User.create!(
    email: 'colm@example.com',
    password: 'password1',
    is_admin: true
)
puts "Created admin! email: colm@example.com, password: password1"


file_path = Rails.root.join('db', 'seed_data', 'covid_sample_data.json')
data = JSON.parse(File.read(file_path))


country_code_2_letter_map = {}

ISO3166::Country.all.map do |item|
  country_code_2_letter_map[item.alpha3] = item.alpha2
end

ActiveRecord::Base.transaction do
  puts "Hold on, this could take a while..."
  data.each_with_index do |item, index|
    begin
      CovidStat.create!({
                            country: item["country"],
                            country_code: country_code_2_letter_map[item["country_code"]],
                            continent: item["continent"],
                            population: item["population"],
                            indicator: item["indicator"],
                            weekly_count: item["weekly_count"],
                            year_week: item["year_week"],
                            rate_14_day: item["rate_14_day"],
                            cumulative_count: item["cumulative_count"],
                            source: item["source"],
                            note: item["note"]
                        })
    rescue Exception => e
      puts "Skipping record ##{index} causing #{e.class}"
      next
    end
  end
end
puts "Created #{CovidStat.count} CovidStat records!"
puts "Finished seeding database!"
