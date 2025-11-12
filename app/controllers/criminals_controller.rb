class CriminalsController < ApplicationController
  before_action :set_prison, only: %i[ create ]

  def new
  end

  def create
    @criminal = Criminal.new(criminal_params)
    @criminal.prison = @prison

    if @criminal.save!
      redirect_to @prison, notice: "Criminal was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    # raise
    @criminal = Criminal.find(params[:id])
    @criminal.destroy!
    redirect_to prison_url(@criminal.prison), notice: "Prison was successfully destroyed.", status: :see_other
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_prison
    @prison = Prison.find(params[:prison_id])
  end

  # Only allow a list of trusted parameters through.
  def criminal_params
    params.require(:criminal).permit(:name, :image_url)
  end
end
