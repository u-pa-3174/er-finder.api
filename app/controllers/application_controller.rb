class ApplicationController < ActionController::API
        include DeviseTokenAuth::Concerns::SetUserByToken
  config.api_only = true
end
