ORDS consists of a core and modules where the core has some components later described. Both the core and modules is maintained by ORDS staff and the community while the community is encouraged to create modules and the staff of ORDS will focus on maintaining the core. ORDS has no clear limits to how many modules, and thereby functionalities that can be supported, which makes it ideal for anything from small confined, to large-scale complex telemedicine solutions. ORDS is illustrated in a setup in the following figure. Since the HTTP REST protocol, as specified by HL7 FHIR, is used, ORDS is client-independent, where any client using the HTTP protocol can be used. Two understand how a request is routed internally within ORDS so a specific action is executed pleas see [Routing](https://github.com/MedSolve/ords-fhir/wiki/Routing).

![Abstract architecture](http://ords.io/docs/img/concept-arch.png)

# Modules
The architecture is loosely coupled where modules are depended on the core and use dependency inversion and [dependency injection](https://github.com/MedSolve/ords-fhir/wiki/Dependency-injection) principles to change and extend capabilities of the ORDS core. These principles make sure that ORDS will continue to be extendable and adaptable to the specific telemedicine use case. The modules a developer create and the core itself is published on [npm](https://www.npmjs.com/browse/depended/ords-fhir) since the platform is quite popular and have many important functionalities (version control, dependency control etc.). In the following figure and abstract illustration of ORDS is made.

![Abstract concept drawing](http://ords.io/docs/img/concept.png)

In this illustration two modules are given: authorisation and authentication (auth), and database connection (dbcon). These functionalities the modules give, would normally be included in a core system. This is done in modules since it allows for use of any database technology that a developer might wish for and any authentication and or authorisation technology. ORDS has two components [DatabaseComponent](https://github.com/MedSolve/ords-fhir/wiki/Database) and [AuthComponent](https://github.com/MedSolve/ords-fhir/wiki/Auth) that help support these type of modules. 

# Internal components
ORDS consist of some software components where two components components _AuthComponent_ and _DatabaseComponent_ are given as examples. Each of the components consists of a component named after the respective directory and their purpose. In each component middleware and models might exists besides the component itself. These are all exposed as (component name some) _SomeComponent_, _SomeMiddleware_ and _SomeModels_. All components have their own wiki page by the _SomeComponent_ naming.

# Other internal parts
Besides the components some [HL7 FHIR](https://www.hl7.org/fhir/resourcelist.html) models are exposed as _Models_ and a main class _Application_. This main class is what is to be used to create a new instance of to start ORDS. ORDS can be [configured](https://github.com/MedSolve/ords-fhir/wiki/Configuration) for minor adaptations of ORDS.

# Build to scale 
ORDS uses the [cluster](https://nodejs.org/api/cluster.html) library from [Node.js](https://nodejs.org/en/) in the Application class. This means that once an instance of the Application class is made, a process will be created on each cpu of the server that ORDS is implemented on and thereby scale with hardware.