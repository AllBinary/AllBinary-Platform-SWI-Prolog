% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptInputNode', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcBasicProfileActionScriptInputNode', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicProfileActionScriptInputNode', s, jnew, [l_node],
    [ret(alloc('JcBasicProfileActionScriptInputNode', jinit_JcBasicProfileActionScriptInputNode, [l_node], false))]).

jmethod('JcBasicProfileActionScriptInputNode', i, jinit_JcBasicProfileActionScriptInputNode, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionScriptInputData', 'NAME'), send(l_node, jm_getChildNodes, [])]))]).

    
jmethod('JcBasicProfileActionScriptInputNode', s, jnew, [],
    [ret(alloc('JcBasicProfileActionScriptInputNode', jinit_JcBasicProfileActionScriptInputNode, [], false))]).

jmethod('JcBasicProfileActionScriptInputNode', i, jinit_JcBasicProfileActionScriptInputNode, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicProfileActionScriptInputNode', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptInputData', 'NAME')])),
        ret(l_node)]).

