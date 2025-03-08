FROM ruby:3.4.2  

# 必要なパッケージをインストール
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    default-mysql-client \
    vim \
    libyaml-dev

# 作業ディレクトリの作成
RUN mkdir /myapp

WORKDIR /myapp

# Gemfile と Gemfile.lock をコピー
COPY Gemfile Gemfile.lock ./

# Gemのインストール
RUN bundle install

# アプリケーションのコードをコピー
COPY . .

# コンテナ起動時のコマンドを設定
CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails s -p 3000 -b '0.0.0.0'"]
