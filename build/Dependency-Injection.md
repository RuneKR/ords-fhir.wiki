# Dependency Injection
This act as an component but only exposes a _DependencyInjectorComponent_. When using ORDS one can use an instance of a _DependencyInjector_ class called _DependencyInjectorComponent_. The purpose of this is to provide [singletons](https://en.wikipedia.org/wiki/Singleton_pattern) to any class that might need a singleton of another class. _DependencyInjectorComponent_ has some functionality that are designed to be used as a [decorator](https://www.typescriptlang.org/docs/handbook/decorators.html). This means  _experimentalDecorators: true_ should be set in your project _tsconfig.json_. An example of the annotations possible in the component is given here. There are two notations forms _createWith_ and _inject_.

```javascript
// if you are using ORDS as an npm module
import {DependencyInjectorComponent}  from 'ords-fhir';
// if you are developing an internal component
import {DependencyInjectorComponent}  from '../path/to/dependency-injection';

// another class that is needed a singleton of
import {Anotherclass} from './somepath';

@DependencyInjector.createWith(Anotherclass)
class Test {
    constructor(ac: Anotherclass) {
    
        // Test is instantiated automatically and Anotherclass singleton is injected
    }
}

class AnotherTest {
    // when AnotherTest is instantiated the property ac contains a singleton of Anotherclass
    @DependencyInjector.inject(Anotherclass)
    private ac: Anotherclass
}
```

# Reading next
If you were reading something prior to this page and needed to understand dependency injection to understand that part, go back and read that again. Otherwise you should continue to what is interesting for you to read up about. Probably the [RoutingComponent](https://github.com/MedSolve/ords-fhir/wiki/Routing).  
