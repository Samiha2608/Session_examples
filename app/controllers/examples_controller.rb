class ExamplesController < ApplicationController
  def show
    respond_to do |format|
      format.html { render plain: "Rendering HTML format" }
      format.json { render json: { message: "Rendered JSON format" } }
      format.xml { render xml: { message: "Rendered XML format" } }
    end
  end
end
