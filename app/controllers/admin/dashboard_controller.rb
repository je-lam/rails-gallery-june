module Admin
  class DashboardController < BaseController
    def show
      @pending_submissions_count = ExhibitionArtwork.pending_review.count
      @artists_count = Artist.count
      @artworks_count = Artwork.count
      @exhibitions_count = Exhibition.count
    end
  end
end
