In order to adapt ORDS to fit the needs og a use case the following environment variables has been created:
* LIMIT_UPLOAD_MB
* WHITELIST
* DOMAIN

This environment variables can be set anywhere by the following syntax. The value set indicates amount of MB that can be uploade in a request to ORDS.

```javascript
process.env.LIMIT_UPLOAD_MB = 0.1
```

WHITELIST indicate domains and ip's that are allowed to communicate with the server when speaking in the context of [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/Access_control_CORS). Domain tells ORDS what domain that is used by client to access the implementation.

When a new ORDS Application is started a configuration object can be passed. That object contains the keys:
* port
* prefix

Most of these should be self explaining meaning the port describe what port to launch ORDS on, prefix indicate a path that will be added to all the [routes](http://expressjs.com/en/guide/routing.html) of the system. The whitelist is an array of domains that are allowed to acces content in the implementation.