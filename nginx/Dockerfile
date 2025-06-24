# --------------------------------------------------------------------
# reverse-proxy/Dockerfile
# --------------------------------------------------------------------
FROM nginx:1.25-alpine

# デフォルト設定を削除
RUN rm -f /etc/nginx/conf.d/*

# 必要な共有ディレクトリを作成
#   /app/public      … Rails がプリコンパイルした静的ファイルを読む場所
#   /app/tmp/sockets … Puma の UNIX-socket を受け取る場所
RUN mkdir -p /app/public /app/tmp/sockets

# カスタム設定を配置（下で示す nginx.conf）
COPY nginx/nginx.conf /etc/nginx/nginx.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
