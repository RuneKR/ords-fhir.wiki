In order to adapt ORDS to fit the needs of a given use case the following environment variables has been created:

* LIMIT_UPLOAD_MB
* WHITELIST

These environment variables can be set anywhere by the following syntax. The following code indicate value being set that limits the amount of MB that can be uploaded in a request to ORDS.

```javascript
process.env.LIMIT_UPLOAD_MB = 0.1;
```

WHITELIST indicate domains and ip's that are allowed to communicate with the server when speaking in the context of [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/Access_control_CORS). The following syntax shows how to set the variable.

```javascript
process.env.WHITELIST= "example.com,123.322.122.111";
```

When using ORDS a new Instance can be started and configured by doing the following:

```javascript
import {Application}      from “ords-fhir”;
new Application({ port: 8000, prefix: '/api' });
```

Most of these configurations should be self-explaining meaning the port describe what port to launch ORDS on and prefix indicate a path that will be added to all the paths of the [routes](https://github.com/MedSolve/ords-fhir/wiki/Adding-routes) of the system.