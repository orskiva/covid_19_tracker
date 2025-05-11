module Admin
  class CovidStatsController < ApplicationController
    before_action :check_admin

    def index
      @stats = CovidStat.paginate(page: params[:page], per_page: 15)
    end

    def new
      @stat = CovidStat.new
    end

    def create
      @stat = CovidStat.create(covid_stat_params.merge({source: 'Created by admin'}))

      if @stat.save
        redirect_to admin_covid_stats_url, flash: {notice: "New CovidStat added to database!"}
      else
        redirect_to :new_admin_covid_stat, flash: {alert: @stat.errors.full_messages[0]}
      end

    rescue ActionController::ParameterMissing => e
      redirect_to :new_admin_covid_stat, flash: {alert: e.message}
    end

    def edit
      @stat = CovidStat.find(params[:id])
    end


    def update
      @stat = CovidStat.find(params[:id])

      if @stat.update(covid_stat_params)
        redirect_to :admin_covid_stats, flash: {notice: 'Stat updated successfully'}
      else
        redirect_to edit_admin_covid_stat_path(@stat), flash: {alert: @stat.errors.full_messages[0]}
      end
    end

    def destroy
      @stat = CovidStat.find(params[:id])
      @stat.destroy

      redirect_to :admin_covid_stats, flash: {notice: 'Stat deleted successfully'}
    end

    private

    def check_admin
      return if current_user&.is_admin?

      redirect_to home_path, flash: {alert: "Insufficient permissions!"}
    end

    def covid_stat_params
      params.expect(covid_stat: [:country_code, :continent, :indicator, :name, :population, :weekly_count, :rate_14_day, :cumulative_count, :note])
    end
  end
end
