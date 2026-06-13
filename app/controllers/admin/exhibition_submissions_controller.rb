module Admin
  class ExhibitionSubmissionsController < BaseController
    def index
      @submissions = ExhibitionArtwork.pending_review
        .includes(:exhibition, :artwork, :submitted_by)
        .order(created_at: :asc)
    end

    def approve
      submission = ExhibitionArtwork.find(params[:id])
      submission.approved!
      redirect_to admin_exhibition_submissions_path, notice: "Submission approved."
    end

    def reject
      submission = ExhibitionArtwork.find(params[:id])
      submission.rejected!
      redirect_to admin_exhibition_submissions_path, notice: "Submission rejected."
    end
  end
end
