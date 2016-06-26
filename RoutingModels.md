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