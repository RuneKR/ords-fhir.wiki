# Routing
Routing act as an component and that include the component itself, models and middleware. Since the project follow [HL7 FHIR](https://www.hl7.org/fhir/) it might be a good idea to read about that standard too to understand the REST API and the content of some of the models exposed here. Hopefully you do not need to read their documentation to do an implementation of ORDS. The same goes for the [express](http://expressjs.com) framework that ORDS uses to capture and responds to requests send by a client.

#Component
Many routes specified by [HL7 FHIR](https://www.hl7.org/fhir/http.html) are already added. Routes and how they are used are defined by [express](http://expressjs.com/en/guide/routing.html). If a developer wish to add routes him/her self then it is possible to use this component. In this class routes can be added to specific HTTP methods such as get, post or put. Adding routes follow the same syntax for all methods:

```javascript
// rc is reference to RoutingComponent singleton
rc.get('path', options, RequestHandler);
```

The code example will allow get request to a given _/someresource/path_ and the _RequestHandler_ will run. The options element contain information about what middleware might needed to be run. Full list of options are:

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| protected  | Boolean | User should be authenticated to use the route           |
| isResource | Boolean | Route is for all resources                              |
| middleware | Object  | Contains key parsers                                    |
| - parsers  | Object  | Contains key user and body                              |
| -- body    | Boolean | Parse HTTP body of the request                          |
| -- user    | Boolean | Parse information about the user performing the request |

If the _isResource_ is not set the prefix _/someresource/_ will not be added to the path.

# Models
The content of a [request](http://expressjs.com/en/api.html#req) and a [response](http://expressjs.com/en/api.html#res) is specified by express and included as models in this component. Besides the fields described by the express documentation two fields has been added to the request object: resource and user.

| Property   | Type     | Value                                                                            |
|------------|----------|----------------------------------------------------------------------------------|
| resource   | Resource | Contains information about what Resource is being interacted with in the request |
| user       | User     | Contains information about the user performing the request                       |

The response object have just been added one field.
* result

The content of result depend on what kind of operation is being performed and can be anything. This is what data there is send back to the requester. In order to fully understand a request, a response and their content please see [express](http://expressjs.com/en/api.html) own documentation.

# Middleware
The following middleware is allowed with this component. 

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| parsers    | Object  | Contains key user and body                              |
| - body     | Array   | body parsers that reads the body of a request and parse it into a format that is understandable by other middleware later executed. In ORDS parsing of _x-www-form-urlencoded_ and _application/json_ are already included. |
| - user     | Array   | Parse auth information about the user performing the request |
| loggers    | Object  | Contains key input and output                           |
| - input    | Array   | Run just after the request enters ORDS                  |
| - output   | Array   | Run just before a response is send back                 |
