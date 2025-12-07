#--------------------------------------------------
# Build Stage
#--------------------------------------------------
FROM node:22 AS builder
WORKDIR /app

# 依存を先にCOPYする（キャッシュ目的）
COPY ./sample-app/package.json ./sample-app/package-lock.json ./
RUN npm ci

# ソースコードをコピー
COPY ./sample-app/ .

# 本番ビルド
RUN npm run build

#--------------------------------------------------
# Runtime Stage
#--------------------------------------------------
FROM nginx:1.25-alpine AS runner
WORKDIR /usr/share/nginx/html

COPY --from=builder /app/dist ./

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
