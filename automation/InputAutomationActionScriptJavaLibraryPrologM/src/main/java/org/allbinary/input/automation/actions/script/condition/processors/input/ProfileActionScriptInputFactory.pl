% Generated Code Do Not Modify

jclass('JcProfileActionScriptInputFactory', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcProfileActionScriptInputFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcProfileActionScriptInputFactory', s, jnew, [],
    [ret(alloc('JcProfileActionScriptInputFactory', jinit_JcProfileActionScriptInputFactory, [], false))]).

jmethod('JcProfileActionScriptInputFactory', i, jinit_JcProfileActionScriptInputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProfileActionScriptInputFactory', s, jm_getInstance, [l_node],
    [nop,
        local(l_profileActionScriptInputInterface, null),
        if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcKeyboardActionScriptInputData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptInputInterface, new('JcKeyboardActionScriptInput', [l_node]))], [
            if(ne(scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcMouseActionScriptInputData', 'NAME'), send(l_node, jm_getChildNodes, [])]), null), [
            set(l_profileActionScriptInputInterface, new('JcMouseActionScriptInput', [l_node]))], [
            throw(new('JcException', ["No Such ActionScript Input"]))])]),
        ret(l_profileActionScriptInputInterface)]).

