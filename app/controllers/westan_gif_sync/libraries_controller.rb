# frozen_string_literal: true

module WestanGifSync
  class LibrariesController < ::ApplicationController
    requires_login
    before_action :ensure_owner

    def index
      response.headers["Cache-Control"] = "private, no-store"
      render json: { urls: Entry.where(user_id: current_user.id).order(id: :desc).pluck(:url) }
    end

    def create
      urls = params[:urls]
      unless urls.is_a?(Array) && (1..40).cover?(urls.size) && urls.all? { |url| gif_url?(url) }
        raise Discourse::InvalidParameters.new(:urls)
      end
      RateLimiter.new(current_user, "westan-gif-save", 60, 1.minute).performed!
      rows = urls.uniq.map do |url|
        { user_id: current_user.id, digest: Digest::SHA256.hexdigest(url), url: url }
      end
      result = Entry.insert_all(rows, unique_by: %i[user_id digest], returning: %w[id])
      render json: { added: result.rows.size }
    end

    private

    def ensure_owner
      raise Discourse::InvalidAccess unless params[:user_id] == current_user.id.to_s
    end

    def gif_url?(url)
      return false unless url.is_a?(String) && url.bytesize.between?(1, 8192)
      uri = URI.parse(url)
      uri.is_a?(URI::HTTP) && uri.host.present? && uri.userinfo.nil? && uri.fragment.nil? &&
        (uri.path.to_s.match?(/\.gif\z/i) ||
          URI.decode_www_form(uri.query.to_s).any? { |k, v| k == "format" && v.casecmp?("gif") })
    rescue ArgumentError, URI::InvalidURIError
      false
    end
  end
end
