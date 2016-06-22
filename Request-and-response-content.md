Interfaces describing the content of a request and a response is located in _interfaces/RouteInterfaces.ts_. 
A reuest contains the following:
* body
* resource
* user
* query

Body contains information about the request body. The resource contains information about what Resource is being interacted with in the request. User contains information about the user performing the request and query about what query params that are specified in the request. Body and query are to be understad as the HTTP query and HTTP body of a request. A response contains:
* result

The content of result depend on what kind of operation is being performed and can be anything. This is what is send back to the requester. In order to fully understand a request, a response and their content please see [express](http://expressjs.com/en/api.html) own documentation.