Architecture
ORDS consists of a core and some modules. Both the core and modules is maintained by ORDS staff and the community while the community is encouraged to create modules and the staff of ORDS will focus on maintaining the core. ORDS has no clear limits to how many modules, and thereby functionalities that can be supported, which makes it ideal for anything from small confined, to large scale complex telemedicine solutions. ORDS is illustrated in a setup in the following figure. Since the HTTP REST protocol, as specified by HL7 FHIR, is used, ORDS is client-independent, where any client using the HTTP protocol can use it. 

![Abstract architecture](http://ords.io/docs/img/concept-arch.png)

The architecture is loosely coupled where modules are depended on the core and utilise dependency inversion and dependency injection principles to modify and extend capabilities of the ORDS core. These principles ensure that ORDS will continue to be extendable. The modules a developer create and the core itself is published on npm since the platform is quite popular and have many important functionalities (version control, dependency control etc.). In the following figure and abstract illustration of ORDS is made.

![Abstract concept drawing](http://ords.io/docs/img/concept.png)

In this illustration two modules are given: authorisation and authentication (auth), and database connection (dbcon). These functionalities the modules give would normally be included in a core system, however the ORDS core utilises these as external modules. This is done since it allows for use of any database technology that a developer might wish for and any authentication and or authorisation technology.