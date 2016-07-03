# Routing
Routing act as a component and that include the component itself, models and middleware. ORDS uses the [express](http://expressjs.com) framework. Hopefully you do not need to read their documentation to do an implementation of ORDS. The basic of routing is illustrated in the following fingure.

![Abstract concept drawing](https://ords.io/docs/img/routing/component.png)

A request is send to ORDS and a response is send back. The request hits the _Router_ in ORDS that reads the request and create an empty _Response_. The reference to these objects are passed along to each of the _RequestHandler_'s along with a _NextFunction_. This is basicaly a reference to the next _RequestHandler_ that needs to be executed. When using the _RoutingComponent_ one can add new stacks of _RequestHandler_'s. The stack added to a specfic path and HTTP method as defined is called a route. Adding routes follow the same syntax for all HTTP methods:

```javascript
// rc is reference to RoutingComponent singleton
rc.get('path', RouteOptions, RequestHandler);
```

The code example will allow HTTP get request to a given _/someresource/path_ and the _RequestHandler_ will run. It is shown that it is just a single _RequestHandler_ and not a stack that are added. There will be added a stack to the _Router_ however, this depends on what options are specificed. Full list of options is:

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| protected  | Boolean | User should be authenticated to use the route           |
| isResource | Boolean | Route is for all resources                              |
| middleware | Object  | Contains key parsers                                    |
| - parsers  | Object  | Contains key user and body                              |
| -- body    | Boolean | Parse HTTP body of the request                          |
| -- user    | Boolean | Parse information about the user performing the request |

If the _isResource_ is not set the prefix _/someresource/_ will not be added to the path.

# Middleware
As specificed in the introduction to this component a stack of _RequestHandlers_'s are being executed. This is basicaly the principles of middleware. The _Request_, _Response_ and _NextFunction_ is called. Note that the _NextFunction_ should not be called with any arguments as these are passed automaticly. Middlewares can be defined in any component. In this the following middleware is included.

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| parsers    | Object  | Contains key user and body                              |
| - body     | Array   | body parsers that reads the body of a request and parse it into a format that is understandable by other middleware later executed. In ORDS parsing of _x-www-form-urlencoded_ and _application/json_ are already included. |
| - user     | Array   | Parse auth information about the user performing the request |
| loggers    | Object  | Contains key input and output                           |
| - input    | Array   | Run just after the request enters ORDS                  |
| - output   | Array   | Run just before a response is send back                 |

# Models
These models are included within the _RoutingComponent_:

| Property       | Type      | Info                                                    |
|----------------|-----------|---------------------------------------------------------|
| NextFunction   | Interface | Reference to the next handler in stack                  |
| Request        | Interface | Information about the request                           |
| RequestHandler | Interface | Function that handles an incomming request              |
| Response       | Interface | The response to a request                               |
| RouteOptions   | Interface | Options a route can have                                |
| Router         | Class     | Express Router that is used in this component           |

The content of a [request](http://expressjs.com/en/api.html#req) and a [response](http://expressjs.com/en/api.html#res) is specified by express and included as models in this component. Besides the fields described by the express documentation two fields has been added to the request object: resource and user.

| Property   | Type     | Value                                                                            |
|------------|----------|----------------------------------------------------------------------------------|
| resource   | Resource | Contains information about what Resource is being interacted with in the request |
| user       | User     | Contains information about the user performing the request                       |

The response object have just been added one field.
* result

The content of result depend on what kind of operation is being performed and can be anything. This is what data there is send back to the requester. In order to fully understand a request, a response and their content please see [express](http://expressjs.com/en/api.html) own documentation.
