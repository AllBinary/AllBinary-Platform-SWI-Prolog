% Generated Code Do Not Modify

jclass('JcProfileActionScriptConditionFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcProfileActionScriptConditionFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcProfileActionScriptConditionFactory', s, jnew, [],
    [ret(alloc('JcProfileActionScriptConditionFactory', jinit_JcProfileActionScriptConditionFactory, [], false))]).

jmethod('JcProfileActionScriptConditionFactory', i, jinit_JcProfileActionScriptConditionFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProfileActionScriptConditionFactory', s, jm_getInstance, [l_node],
    [nop,
        local(l_profileActionScriptConditionInterface, null),
        if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcColorAtActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptConditionInterface, new('JcColorAtActionScriptCondition', [l_node]))], [
            if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcTimeIntervalActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptConditionInterface, new('JcTimeIntervalActionScriptCondition', [l_node]))], [
            if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcAlwaysActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptConditionInterface, new('JcAlwaysActionScriptCondition', [l_node]))], [])])]),
        ret(l_profileActionScriptConditionInterface)]).

