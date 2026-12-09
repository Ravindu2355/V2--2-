FROM alpine:3.21

RUN apk add --no-cache \
    curl unzip nginx nodejs

RUN mkdir -p /usr/local/bin/xray \
    && curl -L https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    -o /tmp/xray.zip \
    && unzip /tmp/xray.zip -d /usr/local/bin/xray \
    && chmod +x /usr/local/bin/xray/xray

WORKDIR /app

COPY . .

EXPOSE 8080

CMD ["sh", "-c", "node index.js & /usr/local/bin/xray/xray run -config /app/config.json"]
