% Generated Code Do Not Modify

jclass('JcMouseActionScriptInputData', 'JObject', [], [], ['NAME' = null, 'BUTTONS' = null, 'MOVE' = null, 'MOVE_X' = null, 'MOVE_Y' = null], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcMouseActionScriptInputData', s, jclinit, [],
    [nop,
        set(sf('JcMouseActionScriptInputData', 'NAME'), "MOUSE_ACTION_INPUT_NAME"),
        set(sf('JcMouseActionScriptInputData', 'BUTTONS'), "MOUSE_ACTION_INPUT_BUTTONS"),
        set(sf('JcMouseActionScriptInputData', 'MOVE'), "MOUSE_ACTION_INPUT_MOVE"),
        set(sf('JcMouseActionScriptInputData', 'MOVE_X'), "MOUSE_ACTION_INPUT_MOVE_X"),
        set(sf('JcMouseActionScriptInputData', 'MOVE_Y'), "MOUSE_ACTION_INPUT_MOVE_Y")]).

    
jmethod('JcMouseActionScriptInputData', s, jnew, [],
    [ret(alloc('JcMouseActionScriptInputData', jinit_JcMouseActionScriptInputData, [], false))]).

jmethod('JcMouseActionScriptInputData', i, jinit_JcMouseActionScriptInputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

