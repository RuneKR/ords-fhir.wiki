Database act as an component and that include the component itself and middleware. There is not a direct connection to a database in ORDS instead middleware should be used to perform actual database interactions.

# Component
The component is just executing the middleware. More documentation come..

# Middleware
Since there are no direct connection to a database ORDS instead allows for middleware that can handle that functionality. There can be added middleware to perform the following operations. These are all specified by [HL7 FHIR](https://www.hl7.org/fhir/http.html) where more information can be read about them. Since all middleware is pass the request and response object please see the content of them in [Routing](https://github.com/MedSolve/ords-fhir/wiki/Routing).

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| create     | Array   | Create operations in the database                       |
| read       | Array   | Read from the database                                  |
| update     | Array   | Update content in the database                          |
| patch      | Array   | Patch content in the database                           |
| delete     | Array   | Delete something in the database                        |
| history    | Array   | Read the history of some data                           |

When the middleware is run to perform the actual database operation they should be added as actors. They can also be added as filters. This is specified in the following table.

| Property   | Type    | Value                                                   |
|------------|---------|---------------------------------------------------------|
| actors     | Object  | Operations middleware                                   |
| filters    | Object  | Contains key input and output                           |
| - input    | Array   | Operations middleware                                   |
| - output   | Array   | Operations middleware                                   |
