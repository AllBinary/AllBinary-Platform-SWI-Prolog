% Generated Code Do Not Modify

jclass('JcKeyboardActionScriptInputData', 'JObject', [], [], ['NAME' = null, 'KEY' = null, 'DELAY_BETWEEN_KEYS' = null, 'PRESS' = null, 'RELEASE' = null], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcKeyboardActionScriptInputData', s, jclinit, [],
    [nop,
        set(sf('JcKeyboardActionScriptInputData', 'NAME'), "KEY_ACTION_INPUT_NAME"),
        set(sf('JcKeyboardActionScriptInputData', 'KEY'), "KEY_ACTION_INPUT_KEY"),
        set(sf('JcKeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS'), "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"),
        set(sf('JcKeyboardActionScriptInputData', 'PRESS'), "KEY_ACTION_INPUT_PRESS"),
        set(sf('JcKeyboardActionScriptInputData', 'RELEASE'), "KEY_ACTION_INPUT_RELEASE")]).

    
jmethod('JcKeyboardActionScriptInputData', s, jnew, [],
    [ret(alloc('JcKeyboardActionScriptInputData', jinit_JcKeyboardActionScriptInputData, [], false))]).

jmethod('JcKeyboardActionScriptInputData', i, jinit_JcKeyboardActionScriptInputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

