class LinksController < ApplicationController
    
    def index
        #display all links with click counts in desc order for newest 1st
        #TODO: Pagination,filtering, search, and sort wil be needed in future after scaling
        @links = Link
            .left_joins(:visits)
            .select("links.*, COUNT(visits.id) AS visits_count")
            .group("links.id")
            .order(created_at: :desc)
  end

  def new
    #display the form used to create new shorten link
    @link = Link.new
  end

  def create
    #create new  shorten link, custom slug may be provided, or model wil generate new one
    @link = Link.new(link_params)
    if @link.save
        # TODO: Add logging for link creation events .... Rails.logger(debug, info, warn, error)
        redirect_to link_path(@link.slug),
                notice: "Short link created successfully."
    else
        render :new, status: :unprocessable_entity
    end
  end

  def show
    @link =  Link.find_by!(slug: params[:slug])
    @total_visits = @link.visits.count
    @visits = @link.visits
                    .select(:id, :created_at, :user_agent, :referrer) #from scope timestamp, user agent, and referrer.
                    .order(created_at: :desc)
                    .limit(50) #from scope last 50 visits
  end

  private

  def link_params
    #strong params, allow custom slug... will create new one if not included
    params.require(:link)
            .permit(:name, :target_url, :slug)
  end

end
