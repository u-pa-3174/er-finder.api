FROM ruby:3.1.2-alpine3.15

# 環境変数の設定（任意）
ENV LANG=C.UTF-8 \
    TZ=Asia/Tokyo \
    BUNDLER_VERSION=2.4.22

# 必要なパッケージを apk でインストール
RUN apk update && apk add --no-cache \
  build-base \
  libpq \
  postgresql-dev \
  nodejs \
  mysql-client \
  mysql-dev \
  vim \
  yaml-dev \
  tzdata \
  bash \
  git


# 作業ディレクトリの作成
RUN mkdir /myapp
WORKDIR /myapp

# Gemfile と Gemfile.lock をコピーして bundle install
COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v "$BUNDLER_VERSION" && bundle install

# アプリケーションのコードをコピー
COPY . .

# コンテナ起動時のコマンドを設定
#CMD ["sh", "-c", "bundle exec rails db:migrate && exec bundle exec puma -C config/puma.rb"]

#seed用
CMD ["sh", "-c", "bundle exec rails db:migrate && bundle exec rails db:seed && exec bundle exec puma -C config/puma.rb"]
