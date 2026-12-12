% Generated Code Do Not Modify

jclass('JcTimeIntervalActionScriptConditionData', 'JObject', [], [], ['NAME' = null, 'TIME' = null], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcTimeIntervalActionScriptConditionData', s, jclinit, [],
    [nop,
        set(sf('JcTimeIntervalActionScriptConditionData', 'NAME'), "TIME_INTERVAL_ACTION_CONDITION_NAME"),
        set(sf('JcTimeIntervalActionScriptConditionData', 'TIME'), "TIME_INTERVAL_ACTION_CONDITION_TIME")]).

    
jmethod('JcTimeIntervalActionScriptConditionData', s, jnew, [],
    [ret(alloc('JcTimeIntervalActionScriptConditionData', jinit_JcTimeIntervalActionScriptConditionData, [], false))]).

jmethod('JcTimeIntervalActionScriptConditionData', i, jinit_JcTimeIntervalActionScriptConditionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

