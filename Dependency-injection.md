When using ORDS as an npm module one can access an instance of the _DependencyInjector_ class called DI. The purpose of this is to provide [singletons](https://en.wikipedia.org/wiki/Singleton_pattern) to any class that might need a singleton. DI is to be used as a decorator that means  _experimentalDecorators: true_ should be set in your projects _tsconfig.json_.

An example is given here with the two notations forms _createWith_ and _inject_

```javascript
import {DI}           from 'ords-core';
import {Anotherclass} from './somepath';

@DI.createWith(Anotherclass)
class Test {
    constructor(ac: Anotherclass) {
    
        // Test is instantiated automatically and Anotherclass singleton is injected
    }
}

class AnotherTest {
    // when AnotherTest is instantiated the property ac contains a singleton of Anotherclass
    @DI.inject(Anotherclass)
    private ac: Anotherclass
}
```