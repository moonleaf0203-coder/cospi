class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:index, :show]

  def top
    @recommended_tweets = Tweet
      .left_joins(:likes)
      .group("tweets.id")
      .order("COUNT(likes.id) DESC, tweets.id DESC")
      .limit(6)

    @popular_keywords = [
      "原神",
      "呪術廻戦",
      "刀剣乱舞",
      "推しの子",
      "ブルーロック"
    ]
  end

  def index
    @tweets = Tweet.all
    search = params[:search]

    if search.present?
      @tweets = @tweets.joins(:user).where(
        "tweets.title LIKE :search
        OR users.name LIKE :search
        OR tweets.character_name LIKE :search",
        search: "%#{search}%"
      )
    end

    if params[:tag_ids]
      @tweets = []
      params[:tag_ids].each do |key, value|      
        @tweets += Tag.find_by(name: key).tweets if value == "1"
      end
      @tweets.uniq!
    end

  end

  def new
    @tweet = Tweet.new
  end


  def create
    @tweet = Tweet.new(tweet_params)

    @tweet.user_id = current_user.id 

    if @tweet.save
      redirect_to @tweet
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to @tweet
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet = Tweet.find(params[:id])
    @tweet.destroy

    redirect_to tweets_path
  end

  private

  def tweet_params
    params.require(:tweet).permit(:title, :element, :about, :image, :character_name, tag_ids: [] )
  end
end

