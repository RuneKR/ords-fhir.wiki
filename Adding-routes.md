Many routes specified by [HL7 FHIR](https://www.hl7.org/fhir/http.html) are already added. If a developer wish to add routes him/her self then it is possible to use a singleton of _RouteManager_ that are located in _lib/RouteManager.ts_. In this class routes can be added to specific HTTP methods such as get, post or put. Adding routes follow the same syntax for all methods:

```javascript
// reference to RouteManager singleton
rm.get('path', options, handlerfunction);
```
This will allow get request to a given /someresource/path and the handlerfunction will run. The options element contain information about what middleware might needed to be run amongst other informations. The informations are:
* protected
* isResource
* middlware

Protected is a boolean that indicate if a user should be logged in to see the route. isResource indicate if the route added is for implemented resources in ORDS. Middleware contain two sub fields user and body. These two booleans indicate if body should be read of the HTTP request and if user information should be read too.