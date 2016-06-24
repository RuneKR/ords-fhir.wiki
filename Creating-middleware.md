As of the _README.md_ ORDS is using [express](http://expressjs.com/en/guide/writing-middleware.html) for middleware. Please read the instruction about the framework carefully if you want to understad the idea behind middleware. 

### Route middleware
Located in the class _RoutingMiddleware_ are all middleware that relates to routes. Two types of middleware can be added:
* parsers
* loggers

The parsers are separated into two components: body and user. Body are meant to be body parsers that reads the body of a request and parse it into a format that is understandable by other middleware later executed. In ORDS parsing of _x-www-form-urlencoded_ and _application/json_ are already included. User parsers auth information about the user. 

Loggers are split into input and output. Middleware that are contained in these is run either when a request is coming to the server or just before a response is send respectively.

### Database middleware
Located in the class _DatabaseMiddleware_ are all middleware that relates to database connection. Two types of middleware can be added:
* actors
* filters

There is not a direct connection to a database in ORDS. Instead one should add a middleware to the actors that do a database operation based on the request. There exist actors for each of the following operations
* create
* read
* update
* delete
* history
* patch

Filters filter either input or output of the actors and can too be added for each operation in the database. This is good if a developer wants to control access to content in the database. 

### Adding middleware
In order to add middleware a reference to a singleton of either _DatabaseMiddleware_ or _RoutingMiddleware_ is needed. See dependency injection for information about how to get a reference.

Then do for example
```javascript
// database middleware reference
dbm.filters.input.push(myfunction.bind(this))
```
The stacks holding references to middleware are just [Arrays](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array) so it is easy to change order of middleware amongst or add new middleware.
