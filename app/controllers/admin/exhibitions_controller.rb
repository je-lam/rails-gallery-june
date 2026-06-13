module Admin
  class ExhibitionsController < BaseController
    before_action :set_exhibition, only: [ :show, :edit, :update, :destroy ]

    def index
      @exhibitions = Exhibition.order(starts_on: :desc)
    end

    def show
      @submissions = @exhibition.exhibition_artworks.includes(:artwork, :submitted_by).order(created_at: :desc)
    end

    def new
      @exhibition = Exhibition.new
    end

    def create
      @exhibition = Exhibition.new(exhibition_params)
      if @exhibition.save
        redirect_to admin_exhibition_path(@exhibition), notice: "Exhibition created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @exhibition.update(exhibition_params)
        redirect_to admin_exhibition_path(@exhibition), notice: "Exhibition updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @exhibition.destroy
      redirect_to admin_exhibitions_path, notice: "Exhibition deleted."
    end

    private

    def set_exhibition
      @exhibition = Exhibition.find(params[:id])
    end

    def exhibition_params
      params.require(:exhibition).permit(:title, :description, :starts_on, :ends_on)
    end
  end
end
