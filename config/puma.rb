# This configuration file will be evaluated by Puma. The top-level methods that
# are invoked here are part of Puma's configuration DSL. For more information
# about methods provided by the DSL, see https://puma.io/puma/Puma/DSL.html.

# Puma starts a configurable number of processes (workers) and each process
# serves each request in a thread from an internal thread pool.
#
# The ideal number of threads per worker depends both on how much time the
# application spends waiting for IO operations and on how much you wish to
# to prioritize throughput over latency.
#
# As a rule of thumb, increasing the number of threads will increase how much
# traffic a given process can handle (throughput), but due to CRuby's
# Global VM Lock (GVL) it has diminishing returns and will degrade the
# response time (latency) of the application.
#
# The default is set to 3 threads as it's deemed a decent compromise between
# throughput and latency for the average Rails application.
#
# Any libraries that use a connection pool or another resource pool should
# be configured to provide at least as many connections as the number of
# threads. This includes Active Record's `pool` parameter in `database.yml`.
# frozen_string_literal: true

max_threads_count = ENV.fetch("RAILS_MAX_THREADS", 5)
min_threads_count = ENV.fetch("RAILS_MIN_THREADS") { max_threads_count }
threads min_threads_count, max_threads_count

# 開発環境ならワーカータイムアウトを長く（デバッグ用）
worker_timeout 3600 if ENV.fetch("RAILS_ENV", "development") == "development"

# 環境を設定（デフォルトはdevelopment）
environment ENV.fetch("RAILS_ENV", "development")

# 本番環境ならUNIXソケットで待ち受け、ログもファイルにリダイレクト
if ENV.fetch("RAILS_ENV", "development") == "development"
  port ENV.fetch("PORT", 3000)
else
  app_root = File.expand_path("..", __dir__)
  bind "unix://#{app_root}/tmp/sockets/puma.sock"
  stdout_redirect "#{app_root}/log/puma.stdout.log", "#{app_root}/log/puma.stderr.log", true
end

pidfile ENV.fetch("PIDFILE", "tmp/pids/server.pid")

# 本番環境でマルチプロセスを使いたいならコメントを外す（サーバースペックに合わせて）
# workers ENV.fetch("WEB_CONCURRENCY") { 2 }
# preload_app!

plugin :tmp_restart
