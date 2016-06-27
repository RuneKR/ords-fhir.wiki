As of the _README.md_ ORDS is using [express](http://expressjs.com/en/guide/writing-middleware.html) for middleware. Please read the instruction about the framework carefully if you want to understand the idea behind middleware. 
#Component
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



# Models
The content of a [request](http://expressjs.com/en/api.html#req) and a [response](http://expressjs.com/en/api.html#res) is specified by express. Besides the fields described by that documentation two fields as been added to the request object: resource and user.

* resource
* user

| Property   | Type     | Value                                                                            |
|------------|----------|----------------------------------------------------------------------------------|
| resource   | Resource | Contains information about what Resource is being interacted with in the request |
| user       | User     | Contains information about the user performing the request                       |

The response object have just been added one field.
* result

The content of result depend on what kind of operation is being performed and can be anything. This is what data there is send back to the requester. In order to fully understand a request, a response and their content please see [express](http://expressjs.com/en/api.html) own documentation.

# Middleware
Two types of middleware can be added:
* parsers
* loggers

The parsers are separated into two components: body and user. Body are meant to be body parsers that reads the body of a request and parse it into a format that is understandable by other middleware later executed. In ORDS parsing of _x-www-form-urlencoded_ and _application/json_ are already included. User parsers auth information about the user. 

Loggers are split into input and output. Middleware that are contained in these is run either when a request is coming to the server or just before a response is send respectively.
