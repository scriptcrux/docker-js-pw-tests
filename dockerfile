# 1. Use the official Playwright Linux environment (comes pre-bundled with system browser dependencies)
FROM mcr.microsoft.com/playwright:v1.60.0-noble

# 2. Setup the application directory
WORKDIR /app

# 3. Copy tracking files first to optimize Docker layer caching
COPY package*.json ./

# 4. Install all framework packages smoothly
RUN npm ci

# 5. Copy the rest of the generated framework structure into the container
COPY . .

# 6. Run the entire test suite dynamically via your scaffolding config
CMD ["npx", "playwright", "test"]
