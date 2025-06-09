# spec/support/auth_helpers.rb

module AuthHelpers
  def auth_headers(user)
    post '/api/v1/auth/sign_in', params: { email: user.email, password: user.password }
    response.headers.slice('client', 'access-token', 'uid', 'token-type')
  end
end
