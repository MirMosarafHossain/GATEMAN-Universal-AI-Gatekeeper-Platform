FROM node:22-alpine
WORKDIR /app
COPY package.json ./
COPY apps ./apps
EXPOSE 3000
ENV HOST=0.0.0.0 PORT=3000 NODE_ENV=production
USER node
CMD ["npm", "start"]
