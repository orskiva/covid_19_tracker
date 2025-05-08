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
  end
end
