# Use Node 20 on Alpine
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files (if you had package.json / package-lock.json)
COPY package*.json ./

# Install dependencies (none for now, but keeps it ready)
RUN npm install

# Copy app source code
COPY . .

# Expose the port Express runs on
EXPOSE 3000

# Run the app
CMD ["node", "index.js"]
