class CreateCovidStats < ActiveRecord::Migration[8.0]
  def change
    create_table :covid_stats do |t|
      t.string :country, null: false
      t.string :country_code, null: false
      t.string :continent, null: false
      t.integer :population, null: false
      t.string :indicator, null: false
      t.integer :weekly_count, null: false
      t.string :year_week, null: false
      t.integer :rate_14_day, null: false
      t.integer :cumulative_count, null: false
      t.string :source, null: false
      t.string :note

      t.timestamps
    end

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
