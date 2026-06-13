namespace :demo_data do
    SITES = [
        {
        name: "Google",
        url: "https://www.google.com",
        slug_prefix: "google"
        },
        {
        name: "Amazon",
        url: "https://www.amazon.com",
        slug_prefix: "amazon"
        },
        {
        name: "Facebook",
        url: "https://www.facebook.com",
        slug_prefix: "facebook"
        },
        {
        name: "Formula 1",
        url: "https://www.formula1.com",
        slug_prefix: "f1"
        },
        {
        name: "Wikipedia",
        url: "https://www.wikipedia.org",
        slug_prefix: "wiki"
        },
        {
        name: "GitHub",
        url: "https://github.com",
        slug_prefix: "github"
        },
        {
        name: "LinkedIn",
        url: "https://www.linkedin.com",
        slug_prefix: "linkedin"
        },
        {
        name: "YouTube",
        url: "https://www.youtube.com",
        slug_prefix: "youtube"
        }
    ].freeze
    USER_AGENTS = [
            "Chrome",
            "Safari",
            "Firefox",
            "Edge"
    ].freeze
    REFERRERS = [
            "https://google.com",
            "https://facebook.com",
            "https://linkedin.com",
            nil
    ].freeze


    desc "Create demo links and visits"
    task seed: :environment do
        count = ENV.fetch("COUNT", 10).to_i
        Link.transaction do
            count.times do |i|
                site = SITES.sample
                link = Link.create!(
                name: "#{site[:name]} #{i}",
                target_url: site[:url],
                slug: "demo-#{site[:slug_prefix]}-#{i}"
                )
                rand(1..100).times do
                    link.visits.create!(
                        visitor_key: "127.0.0.1",
                        user_agent: USER_AGENTS.sample,
                        referrer: REFERRERS.sample,
                        ip: "127.0.0.1"
                    )
                end
            end
        end
        puts "Created #{count} demo links."
    end

    desc "Delete demo links and visits"
    task clear: :environment do
        Link.where("slug LIKE ?", "demo-%").destroy_all
        puts "Deleted demo links and their visits."
    end

    desc "Clear all data and reset IDs"
    task reset: :environment do
        ActiveRecord::Base.connection.execute(
            "TRUNCATE visits, links RESTART IDENTITY CASCADE"
        )
        puts "Database cleared and identity sequences reset."
    end

end