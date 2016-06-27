# Middleware
There is not a direct connection to a database in ORDS. Two types of middleware can be added:
* actors
* filters

 Instead one should add a middleware to the actors that do a database operation based on the request. There exist actors for the following operations:

* create
* read
* update
* delete
* history
* patch

Filters filter either input or output of the actors and can too be added for each operation in the database. This is good if a developer wants to control access to content in the database. 