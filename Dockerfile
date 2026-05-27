FROM node:14

WORKDIR /app

# Copy package.json and package-lock.json first to leverage Docker caching
COPY package*.json ./

RUN npm install

# Copy the rest of the application files
COPY server.js ./
COPY index.html ./
COPY images ./images

EXPOSE 3000

CMD ["node", "server.js"]