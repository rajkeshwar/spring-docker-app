import { useEffect, useRef } from 'react';
import keycloak from './services/keycloak';

function App() {
  const isRun = useRef(false);

  useEffect(() => {
    // Prevent double-initialization in React Strict Mode
    if (isRun.current) return;
    isRun.current = true;

    keycloak.init({ 
      onLoad: 'login-required',
      checkLoginIframe: false 
    })
    .then((authenticated) => {
      console.log("User is authenticated: ", authenticated);
    })
    .catch((err) => {
      console.error("Initialization Error", err);
    });
  }, []);

  return (
    <div className="App">
      <h1>Protected Content</h1>
    </div>
  );
}
export default App;