# 见理成品课站：纯静态页面，用 nginx 托管。
# 架构无关（纯静态 + nginx），amd64 / arm64 同一个镜像都能跑。
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
# 整个仓库一起进镜像：科目目录名是中文，逐个 COPY 在部分客户端上会出编码问题
COPY . /usr/share/nginx/html
RUN rm -f /usr/share/nginx/html/nginx.conf /usr/share/nginx/html/.gitignore

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
