# Packs the companion extension, so the image carries it without a binary in the repo.
FROM node:22-alpine@sha256:83d923b3c7447fd998cbada9d918d67f64efc7375a104f4ce681f0e8cd496400 AS companion
RUN apk add --no-cache zip
COPY companion/ /companion/
RUN sh /companion/build.sh

FROM node:22-alpine@sha256:83d923b3c7447fd998cbada9d918d67f64efc7375a104f4ce681f0e8cd496400
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund
COPY . .
COPY --from=companion /companion/*.vsix /app/companion/
CMD ["node", "/app/server.js"]
