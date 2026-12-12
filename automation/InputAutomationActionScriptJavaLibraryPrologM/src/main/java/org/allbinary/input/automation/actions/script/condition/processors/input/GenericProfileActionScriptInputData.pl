% Generated Code Do Not Modify

jclass('JcGenericProfileActionScriptInputData', 'JObject', [], [], ['NAME' = null, 'TYPE' = null, 'DELAY' = null], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcGenericProfileActionScriptInputData', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileActionScriptInputData', 'NAME'), "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"),
        set(sf('JcGenericProfileActionScriptInputData', 'TYPE'), "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"),
        set(sf('JcGenericProfileActionScriptInputData', 'DELAY'), "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY")]).

    
jmethod('JcGenericProfileActionScriptInputData', s, jnew, [],
    [ret(alloc('JcGenericProfileActionScriptInputData', jinit_JcGenericProfileActionScriptInputData, [], false))]).

jmethod('JcGenericProfileActionScriptInputData', i, jinit_JcGenericProfileActionScriptInputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

