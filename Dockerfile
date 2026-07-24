# 1. Choose a base environment (Node.js)
FROM node:20-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package files first (for better caching)
COPY package.json package-lock.json ./

# 4. Install dependencies
RUN npm install

# 5. Copy the rest of the app's source code
COPY server.js .
COPY  index.html .
COPY styles.css .

# 6. Expose the port your app listens on
EXPOSE 3000

# 7. Command to run the app
CMD ["node", "server.js"]

#/home/linuxbrew/.linuxbrew/etc/nginx/nginx.conf