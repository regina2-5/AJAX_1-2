class EmailsController < ApplicationController
  before_action :set_email, only: %i[show destroy toggle_read]

  def index
    @emails = Email.order(created_at: :desc)
    respond_to do |format|
      format.html
      format.js
    end
  end

  def create
    @email = Email.create(object: Faker::Lorem.sentence(word_count: 4), body: Faker::Lorem.paragraph(sentence_count: 6))
    respond_to do |format|
      format.js
    end
  end

  def show
    unless @email.read?
      @email.update(read: true)
    end
    respond_to do |format|
      format.html
      format.js
    end
  end

  def destroy
    @email.destroy
    respond_to do |format|
      format.js
    end
  end

  def toggle_read
    @email.update(read: !@email.read)
    respond_to do |format|
      format.js
    end
  end

  private

  def set_email
    @email = Email.find(params[:id])
  end
end
