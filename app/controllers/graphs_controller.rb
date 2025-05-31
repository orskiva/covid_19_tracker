class GraphsController < ApplicationController
  def pie
    countries = CovidStat.pluck(:country).uniq

    last_week_for_each_country = countries.map do |country|
      [country, CovidStat.where(country: country).maximum(:year_week)]
    end.to_h

    last_week_for_each_country = last_week_for_each_country.map do |country, week|
      CovidStat.where(country: country, year_week: week)
    end.flatten

    result = {}

    last_week_for_each_country.map do |stat|
      result[stat.country] = stat.rate_14_day
    end

    render json: result.sort_by { |_, v| -v }.first(10).to_h
  end

  def area
    last_10_weeks = CovidStat.last_10_weeks("Ireland")
    render json: last_10_weeks.pluck(:year_week, :weekly_count)
  end

  def lines
    eu_countries = %w[Greece Italy Czechia Sweden Estonia Lithunia Denmark Croatia]
    res = []
    eu_countries.each do |country|
      data = CovidStat.last_10_weeks(country)
      res << {name: country, data: data.pluck(:year_week, :weekly_count)}
    end

    # [
    #     {:name=>"MR", :data=>{Wed, 01 Feb 2017=>41, Wed, 01 Mar 2017=>66, Sat, 01 Apr 2017=>73, Sun, 01 Jan 2017=>44}},
    #     {:name=>"CT", :data=>{Wed, 01 Feb 2017=>4, Wed, 01 Mar 2017=>6, Sat, 01 Apr 2017=>8, Sun, 01 Jan 2017=>52}},
    #     {:name=>"XR", :data=>{Wed, 01 Mar 2017=>1}},
    #     {:name=>"US", :data=>{Sat, 01 Apr 2017=>1, Sun, 01 Jan 2017=>1}}
    # ]
    #
    render json: res.chart_json
  end
end
