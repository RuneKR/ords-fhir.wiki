When using ORDS one can use an instance of the _DependencyInjector_ class called _DIComponent_. The purpose of this is to offer [singletons](https://en.wikipedia.org/wiki/Singleton_pattern) to any class that might need a singleton. _DIComponent_ is to be used as a decorator that means  _experimentalDecorators: true_ should be set in your projects _tsconfig.json_.

An example is given here with the two notations forms _createWith_ and _inject_

```javascript
import {DIComponent}  from 'ords-fhir';
import {Anotherclass} from './somepath';

@DIComponent.createWith(Anotherclass)
class Test {
    constructor(ac: Anotherclass) {
    
        // Test is instantiated automatically and Anotherclass singleton is injected
    }
}

class AnotherTest {
    // when AnotherTest is instantiated the property ac contains a singleton of Anotherclass
    @DIComponent.inject(Anotherclass)
    private ac: Anotherclass
}
```
