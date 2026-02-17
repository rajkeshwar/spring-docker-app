import Keycloak from 'keycloak-js';

// Use port 9090 since Keycloak is exposed on that port
const keycloakConfig = {
  url: window.location.origin.replace(':3000', ':9090'),  // Replace React dev port with Keycloak port
  realm: 'myrealm',
  clientId: 'react-ui-client'
};

const keycloak = new Keycloak(keycloakConfig);

export default keycloak;