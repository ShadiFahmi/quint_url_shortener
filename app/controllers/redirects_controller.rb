class RedirectsController < ApplicationController
    # Requirement:
    # - find the link by slug
    # - record the visit
    # - redirect to the target URL even if record_visit failed
    # - return 404 if slug does not exist
    def show
        link = Link.find_by!(slug: params[:slug])
        record_visit_safely(link)
        redirect_to link.target_url, allow_other_host: true
    end

    def record_visit_safely(link)
        return if request.head?
        return if bot_request?
        link.visits.create!(
            visitor_key: visitor_key,
            user_agent: request.user_agent,
            referrer: request.referrer,
            ip: request.remote_ip
        )
        rescue StandardError => e
            # TODO: Rails Logger for error ,,,, and maybe replace Rails logging with Splunk,
            # TODO: Background jobs for notification
            puts "Visit recording failed for link_id=#{link.id}: #{e.class} - #{e.message}"
    end
    
    def visitor_key
        # 64char hexadecimal to define unique visitors. saves the unique value of visitors without showing it on UI for privicy
        Digest::SHA256.hexdigest("#{request.remote_ip}|#{request.user_agent}")
    end

    def bot_request?
        #bots filtered for common ones 
        #this one need to revisit and logger for analysis info
        user_agent = request.user_agent.to_s.downcase
        user_agent.match?(/bot|crawler|spider|slackbot|facebookexternalhit|twitterbot|whatsapp|preview/)
    end
end
