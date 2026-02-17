# Stop any running containers
docker-compose -f docker-compose.dev.yml down

# Start with new port configuration
docker-compose -f docker-compose.dev.yml up -d