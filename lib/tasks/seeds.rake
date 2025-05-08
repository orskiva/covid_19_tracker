namespace :seeds do
  desc "creates admin users"
  task create_admins: :environment do
    User.create!(
        email: 'colm@example.com',
        password: 'password1',
        is_admin: true
    )
    puts "Created admin! email: colm@example.com, password: password1"
  end

  desc "creates covid stats from JSON file"
  task create_covid_data: :environment do
    file_path = Rails.root.join('db', 'seed_data', 'covid_sample_data.json')
    data = JSON.parse(File.read(file_path))


    ActiveRecord::Base.transaction do
      puts "Hold on, this could take a while..."
      data.each_with_index do |item, index|
        begin
          CovidStat.create!({
                                country: item["country"],
                                country_code: item["country_code"],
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
  end
end
