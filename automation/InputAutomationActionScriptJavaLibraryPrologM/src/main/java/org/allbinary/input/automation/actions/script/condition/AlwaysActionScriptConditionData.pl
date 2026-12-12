% Generated Code Do Not Modify

jclass('JcAlwaysActionScriptConditionData', 'JObject', [], [], ['NAME' = null, 'IS_ON' = null], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcAlwaysActionScriptConditionData', s, jclinit, [],
    [nop,
        set(sf('JcAlwaysActionScriptConditionData', 'NAME'), "ALWAYS_ACTION_CONDITION_NAME"),
        set(sf('JcAlwaysActionScriptConditionData', 'IS_ON'), "ALWAYS_ACTION_CONDITION_IS_ON")]).

    
jmethod('JcAlwaysActionScriptConditionData', s, jnew, [],
    [ret(alloc('JcAlwaysActionScriptConditionData', jinit_JcAlwaysActionScriptConditionData, [], false))]).

jmethod('JcAlwaysActionScriptConditionData', i, jinit_JcAlwaysActionScriptConditionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

