# Stage 1: Build the application
FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

# Stage 2: Create the final image
FROM node:22-alpine AS final
WORKDIR /app
COPY --from=builder /app /app/
EXPOSE 3000
ENV PORT=3000
CMD [ "node", "index.js" ]

