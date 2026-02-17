# === Docker ===
docker-compose -f docker-compose.dev.yml up -d     # Start all services
docker-compose -f docker-compose.dev.yml down      # Stop all services
docker-compose -f docker-compose.dev.yml ps        # Check status
docker-compose -f docker-compose.dev.yml logs -f mysql  # View logs

# === MySQL ===
mysql -h 127.0.0.1 -P 3307 -u appuser -papppassword appdb

# === Get Token ===
TOKEN=$(curl -s -X POST http://localhost:9090/realms/myrealm/protocol/openid-connect/token \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "client_id=react-ui-client" \
  -d "username=developer" \
  -d "password=developer123" \
  -d "grant_type=password" | jq -r .access_token)

# === Test API ===
curl -H "Authorization: Bearer $TOKEN" http://localhost:8080/api/users

# === Spring Boot ===
cd spring-api
mvn spring-boot:run -Dspring-boot.run.profiles=dev

# === View Logs ===
tail -f logs/spring-api.log