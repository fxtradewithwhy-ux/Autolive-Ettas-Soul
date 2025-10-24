FROM debian:12-slim

# install ffmpeg + node
RUN apt-get update && apt-get install -y     ffmpeg     ca-certificates     curl     build-essential  && rm -rf /var/lib/apt/lists/*

# Node (use official)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash -  && apt-get install -y nodejs  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# install backend deps first (production)
COPY backend/package*.json ./backend/
RUN cd backend && npm ci --production

COPY backend ./backend
COPY frontend ./frontend

# build frontend
RUN cd frontend && npm ci && npm run build

WORKDIR /app/backend
EXPOSE 8080
CMD ["node","server.js"]
