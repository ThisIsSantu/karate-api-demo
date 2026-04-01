function fn() {
  var env = karate.env || 'dev';
  karate.log('Environment:', env);

  var config = {
    env: env,
    connectTimeout: 10000,
    readTimeout: 30000,
  };

  if (env === 'dev') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com';
  } else if (env === 'staging') {
    config.baseUrl = 'https://staging-api.example.com';
  } else if (env === 'prod') {
    config.baseUrl = 'https://api.example.com';
  }

  // Reusable auth token — obtained once, shared across all features
  var authResult = karate.callSingle('classpath:api/common/auth.feature', config);
  config.authToken = authResult.token;

  karate.configure('connectTimeout', config.connectTimeout);
  karate.configure('readTimeout', config.readTimeout);

  return config;
}
