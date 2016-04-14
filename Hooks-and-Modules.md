# Hooks
In the code multiple commands are executed and a lot of them can be hooked into. Commands used in ords-fhir that are currently implemented and can be hooked into is described below. 

## Core commands

| Command           | Description     | Link |
|-------------------|-----------------|------|
| connectToDatabase | Pleas describe  | etc  |
 

## How to use the hooks
Located in 'src/lib/hook.ts' are an instance called hook. This is an instance of the Hook class that exists in the same file. The hook instance is used as a singleton in the entire application and in external modules. To the hook instance is used by an external module it is automatically injected alongside configuration for that module. From ords-fhir the module is included in the following way:

```javascript
import {hook} from './Path/to/Hook';
```

To add a hook to a command just used the addHook function, specify the name of an command, a name representing the hook and the hook itself. If the name of the command does not exists a new command by that name is automatically created. This new command is not fired unless manually done so. The name of the hook is used as an reference so that it can be unhooked later if needed. An example of how to add the hook and what is returned is described below:

```javascript
hook.addHook(command: string, name: string, hook: Function): void
```

To remove a hook from a command, use the removeHook function and specify the name of the command and the hook. If the command does not exist and error is thrown. If the hook does not, nothing happens.

```javascript
hook.removeHook(command: string, name: string): void
```

Core commands are automatically fired in the code where it is needed. To manually fire all hooks for a command, use the function doHook and specify the command name and the arguments to pass to the hooks. Arguments can be anything but only one parameter is provided to hook functions. To provide multiple values an array or object containing those values can be passed along as an argument. Hooks are expected to be synchronous. If asynchronous code is used in a hook subsequent hooks might finish before that hook and provide unsatisfactory results. To execute all hooks in a command see the following:

```javascript
hook.doHooks(command: string, args: any): void
```

# Modules
In order to provide flexible solution that can be adapted to both different database systems and different purposes (use cases) a core system that can use external modules has been created. Instead of creating a module system from scratch, the module system [npm](https://www.npmjs.com) has been chosen since it is already widely used. A consequence of the modular approach is that the core system (ords-fhir) will not work unless a module is installed that provide a database connection. A list of modules written by the MedSolve Team is listed below, but everyone can create their own modules. 

# ORDS-fhir modules

| Command           | Description     | Link |
|-------------------|-----------------|------|
| connectToDatabase | Pleas describe  | etc  |

# How to use modules
Before a module can be used it has to be installed. This can be done by doing `npm install modulename --save`. When ords-fhir is instantiated a config is passed along it. One key in this configuration is `modules`. This key is an array of objects containing information on modules to be used. These informations is divided into two parts. One containing the config for the module and the other containing the name the module. An example is given below:

```javascript
let moduleConfig = {
    
   // config of module
   config: {
        AWS_ACCESS_KEY:  '',
        AWS_BUCKET: '',
        AWS_SECRET_KEY: '',
        MONGO_URI: ''
   },
   
   // name of module
   module: 'ords-db-mongoaws'
};

let ordsFhirConfig = {
    
    // set params
    LIMIT_UPLOAD_MB: 1,
    PORT: 8000,
    WHITELIST: ['file://', 'http://localhost:8000'],
    
    // include module
    modules: [moduleConfig]
};

```
# How to create a module
This project is written in typescript, but a module can be written in pure NodeJS (javascript). A guide to write NodeJS modules can be found [here](https://docs.npmjs.com/getting-started/creating-node-modules). Modules are included in ords-fhir as any other npm module would normally be. From the module be sure to expose a property called instance. This instance should have a function called init. This function is called with arguments from the config and an the hook instance. 