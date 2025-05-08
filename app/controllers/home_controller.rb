class HomeController < ApplicationController
  skip_before_action :authenticate_user!

  def index
    @stats = CovidStat.paginate(page: params[:page], per_page:15)
  end
end