From node:18-alpine as installer
workdir /app
copy package*.json .
Run npm install
copy . .
Run npm run build
From nginx:latest as deployer
copy --from=installer /app/build /usr/share/nginx/html
