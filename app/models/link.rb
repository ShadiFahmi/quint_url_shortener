class Link < ApplicationRecord
    has_many :visits, dependent: :destroy #one link can have many visits over time

    validates :name, presence: true
    validates :target_url, presence: true
    validates :slug, presence: true, uniqueness: true
    validate :target_url_must_be_valid

    before_validation :generate_slug, on: :create #create a short slug if custom one not provided

    private

    def generate_slug
        # simple for the exercise, maybe change logic in prod (reserved words, retry logic) maybe change the whole generation method
        self.slug = SecureRandom.alphanumeric(6).downcase if slug.blank?
    end

    def target_url_must_be_valid
        url = URI.parse(target_url)
        unless url.is_a?(URI::HTTP) && url.host.present?
            errors.add(:target_url, "Invalid HTTP URL")
            puts("Error target_url_must_be_valid not saving")
        end
        rescue URI::InvalidURIError
            errors.add(:target_url, "must be valid")
    end
end
