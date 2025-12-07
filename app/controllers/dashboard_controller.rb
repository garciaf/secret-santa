class DashboardController < ApplicationController
  def index
    @exchanges = Exchange.includes(pairings: [ :giver, :receiver ]).all
  end
end
