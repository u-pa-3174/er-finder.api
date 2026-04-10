DeviseTokenAuth.setup do |config|
  config.change_headers_on_each_request = false
  config.default_confirm_success_url = 'https://er-finder.api'
  config.token_lifespan = 2.weeks
  config.token_cost = Rails.env.test? ? 4 : 10
  config.headers_names = { 'access-token': "access-token",
  'client': "client",
  'expiry': "expiry",
  'uid': "uid",
  'token-type': "token-type",
  'authorization': "authorization"# この1行を追加
 }
end
