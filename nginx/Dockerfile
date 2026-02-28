# Build React app
FROM node:20-alpine AS react-build
WORKDIR /app

# Copy React app files
COPY ../react-ui/package*.json ./
RUN npm ci

COPY ../react-ui/ ./
RUN npm run build

# NGINX with React build
FROM nginx:1.25-alpine

# Remove default nginx config
RUN rm -rf /etc/nginx/conf.d/default.conf

# Copy custom nginx config
COPY nginx.conf /etc/nginx/nginx.conf
COPY conf.d/ /etc/nginx/conf.d/

# Copy React build to nginx html directory
COPY --from=react-build /app/build /usr/share/nginx/html

# Create directory for SSL certificates
RUN mkdir -p /etc/nginx/ssl

# Expose ports
EXPOSE 80 443

# Start nginx
CMD ["nginx", "-g", "daemon off;"]