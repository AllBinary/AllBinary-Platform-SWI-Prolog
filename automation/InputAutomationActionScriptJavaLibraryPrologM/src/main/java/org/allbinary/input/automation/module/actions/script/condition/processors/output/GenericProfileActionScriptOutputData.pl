% Generated Code Do Not Modify

jclass('JcGenericProfileActionScriptOutputData', 'JObject', [], [], ['NAME' = null, 'TYPE' = null], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcGenericProfileActionScriptOutputData', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileActionScriptOutputData', 'NAME'), "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"),
        set(sf('JcGenericProfileActionScriptOutputData', 'TYPE'), "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE")]).

    
jmethod('JcGenericProfileActionScriptOutputData', s, jnew, [],
    [ret(alloc('JcGenericProfileActionScriptOutputData', jinit_JcGenericProfileActionScriptOutputData, [], false))]).

jmethod('JcGenericProfileActionScriptOutputData', i, jinit_JcGenericProfileActionScriptOutputData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

