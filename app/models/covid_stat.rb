class CovidStat < ApplicationRecord
  validates_presence_of :country, :country_code, :continent, :population, :indicator,
                        :weekly_count, :year_week, :rate_14_day, :cumulative_count, :source

  before_validation :set_country, if: -> { country.blank?}
  before_validation :set_year_week, if: -> { year_week.blank?}

  private

  def set_country
    if country_code
      country = ISO3166::Country[country_code]
      country.translations[I18n.locale.to_s] || country.name
      self.country = country
    end
  end

  def set_year_week
    current_year = Time.zone.now.year
    current_week = Time.now.strftime("%U")

    self.year_week = "#{current_year}-#{current_week}"
  end

  def self.last_10_weeks(country)
    where(country: country).order(:year_week).last(10)
  end
end