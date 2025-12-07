class ParticipantsController < ApplicationController
  before_action :set_exchange
  before_action :set_participant, only: %i[ show edit update destroy ]

  # GET /exchanges/:exchange_id/participants or /exchanges/:exchange_id/participants.json
  def index
    @participants = @exchange.participants
  end

  # GET /exchanges/:exchange_id/participants/1 or /exchanges/:exchange_id/participants/1.json
  def show
  end

  # GET /exchanges/:exchange_id/participants/new
  def new
    @participant = @exchange.participants.build
  end

  # GET /exchanges/:exchange_id/participants/1/edit
  def edit
  end

  # POST /exchanges/:exchange_id/participants or /exchanges/:exchange_id/participants.json
  def create
    @participant = @exchange.participants.build(participant_params)

    respond_to do |format|
      if @participant.save
        format.html { redirect_to [ @exchange, @participant ], notice: "Participant was successfully created." }
        format.json { render :show, status: :created, location: [ @exchange, @participant ] }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @participant.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /exchanges/:exchange_id/participants/1 or /exchanges/:exchange_id/participants/1.json
  def update
    respond_to do |format|
      if @participant.update(participant_params)
        format.html { redirect_to [ @exchange, @participant ], notice: "Participant was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: [ @exchange, @participant ] }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @participant.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /exchanges/:exchange_id/participants/1 or /exchanges/:exchange_id/participants/1.json
  def destroy
    @participant.destroy!

    respond_to do |format|
      format.html { redirect_to exchange_participants_path(@exchange), notice: "Participant was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    def set_exchange
      @exchange = Exchange.find(params[:exchange_id])
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_participant
      @participant = @exchange.participants.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def participant_params
      params.expect(participant: [ :name, :whatsapp_number, :gift_preferences ])
    end
end
