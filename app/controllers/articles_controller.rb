class ArticlesController < ApplicationController
  TABS = %w[overview metadata].freeze

  def index
    @pagy, @articles = pagy(Article.all, limit: 10)
  end

  def show
    @article = Article.find(params[:id])
    @active_tab = TABS.include?(params[:tab]) ? params[:tab] : "overview"
  end
end
