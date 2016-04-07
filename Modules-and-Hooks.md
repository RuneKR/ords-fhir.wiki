# Modules
Instead of creating a module system from scratch we have decided to use [npm](https://www.npmjs.com). This project will not be able to run without at least a database handling module is installed. [Describe why we made a module system] [Describe how modules are used]

# Hooks
The exists different commands in the code that can be hooked into. Current implemented commands is described below. Located in 'src/lib/hook.ts' are an instance called hook that can be used to hook into the commands. This is an instance of the Hook class and is used as a singleton in the entire application and in external modules. Hooks are used widely in ords-fhir and a new commando to be hooked can easily be added. Be aware that other external modules might use other commands as well.

## Core commands
Besides hooks created in their respective external modules the following hooks exists:

* connectToDatabase 

## How to use the hook singleton
If you are developing modules, the hook instance is injected into the module as described above. If you are contributing directly to this project you can do the following:

```javascript
import {hook} from './Path/to/Hook';
```

Ones you have the reference to the singleton you can use it. To add a hook to a command just specify the name of an command, a name representing the hook and the hook itself. If the name of the command does not exists a new command by that name is automatically created. This new command is not fired unless manually done so. The name of the hook is used as an reference so that it can be unhooked later if needed.

```javascript
hook.addHook(command: string, name: string, hook: Function): void
```

To remove a hook from a command pleas specify the command an the name of the hook. If the command does not exist and error is thrown. If the hook does not, nothing happens.

```javascript
hook.removeHook(command: string, name: string): void
```

Commands in core commands are automatically fired in the code where it is needed. To manually fire all hooks for a command, pleas specify the command and the arguments to pass to the hooks. Arguments can be anything but only one parameter is provided to hook functions. To provide multiple values in one argument then do an Array or Object with those values. The hooks are fired synchronously so pleas do not write asynchronously code within hooks.

```javascript
hook.doHook(command: string, args: any): void
```