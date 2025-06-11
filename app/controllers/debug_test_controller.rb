class DebugTestController < ApplicationController
  def inspect
    name = params[:name] || "Guest"
    items = %w[apple banana cherry]

    binding.break  # use this for newer Rails

    response.set_header("X-Debug-Header", "true")

    render json: {
      greeting: "Hello, #{name}!",
      requested_path: request.path,
      method_used: request.method,
      user_agent: request.user_agent,
      selected_items: items
    }
  end
end
