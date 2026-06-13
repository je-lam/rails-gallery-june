class CommentsController < ApplicationController
  def create
    @artwork = Artwork.find(params[:artwork_id])
    @comment = @artwork.comments.build(comment_params.merge(user: current_user))

    if @comment.save
      redirect_to @artwork, notice: "Comment added."
    else
      redirect_to @artwork, alert: @comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    @artwork = Artwork.find(params[:artwork_id])
    @comment = @artwork.comments.find(params[:id])

    unless @comment.user == current_user || current_user.admin?
      redirect_to @artwork, alert: "Not authorized."
      return
    end

    @comment.destroy
    redirect_to @artwork, notice: "Comment removed."
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
