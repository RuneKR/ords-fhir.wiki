Many routes specified by [HL7 FHIR](https://www.hl7.org/fhir/http.html) are already added. Route and how is is used are defined by [express](http://expressjs.com/en/guide/routing.html). If a developer wish to add routes him/her self then it is possible to use the RoutingComponent. In this class routes can be added to specific HTTP methods such as get, post or put. Adding routes follow the same syntax for all methods:

```javascript
// rc is reference to RoutingComponent singleton
rc.get('path', options, handlerfunction);
```
This will allow get request to a given /someresource/path and the handlerfunction will run. The options element contain information about what middleware might needed to be run. Full list of options are:

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| protected  | Boolean | User should be authenticated to use the route           |
| isResource | Boolean | Route is for all resources                              |
| middleware | Object  | Contains key parsers                                    |
| - parsers  | Object  | Contains key user and body                              |
| -- body    | Boolean | Parse HTTP body of the request                          |
| -- user    | Boolean | Parse information about the user performing the request |

