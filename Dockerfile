FROM node:24-bookworm-slim AS frontend-build
WORKDIR /frontend

COPY Guest_App_Frontend/package*.json ./
RUN npm ci
COPY Guest_App_Frontend/ ./
RUN VITE_API_URL=/api npm run build

FROM node:24-bookworm-slim
WORKDIR /app

LABEL org.opencontainers.image.source="https://github.com/edvardsmazprecnieks/Guest_App"

COPY Guest_App_Backend/package*.json ./
RUN npm ci
COPY Guest_App_Backend/ ./
COPY --from=frontend-build /frontend/dist/ ./public/

USER node
EXPOSE 3000
CMD ["node", "src/app.ts"]