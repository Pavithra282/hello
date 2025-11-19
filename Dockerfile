#step1 Build Stage 
FROM node:18 As build 
WORKDIR /app
COPY package*.json ./
RUN npm insatll
COPY . .

# stage 2 - Runtime Stage 
FROM node:18-slim
WORKDIR /app
COPY --from=build /app /app
EXPOSE 3000
CMD ["node","index.js"]

