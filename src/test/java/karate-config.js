function fn() {
  var token = java.lang.System.getenv('GOREST_TOKEN');
  if (!token) {
    token = karate.properties['gorest.token'];
  }

  return {
    baseUrl: 'https://gorest.co.in/public/v2',
    accessToken: token
  };
}
