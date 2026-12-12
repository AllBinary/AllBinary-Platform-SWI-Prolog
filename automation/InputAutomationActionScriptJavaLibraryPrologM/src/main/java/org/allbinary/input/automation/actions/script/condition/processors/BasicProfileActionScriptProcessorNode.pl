% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptProcessorNode', 'JObject', [], [], [], 'org.allbinary.input.automation.actions.script.condition.processors', class).

jmethod('JcBasicProfileActionScriptProcessorNode', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicProfileActionScriptProcessorNode', s, jnew, [l_node],
    [ret(alloc('JcBasicProfileActionScriptProcessorNode', jinit_JcBasicProfileActionScriptProcessorNode, [l_node], false))]).

jmethod('JcBasicProfileActionScriptProcessorNode', i, jinit_JcBasicProfileActionScriptProcessorNode, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionScriptProcessorData', 'NAME'), send(l_node, jm_getChildNodes, [])]))]).

    
jmethod('JcBasicProfileActionScriptProcessorNode', s, jnew, [],
    [ret(alloc('JcBasicProfileActionScriptProcessorNode', jinit_JcBasicProfileActionScriptProcessorNode, [], false))]).

jmethod('JcBasicProfileActionScriptProcessorNode', i, jinit_JcBasicProfileActionScriptProcessorNode, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicProfileActionScriptProcessorNode', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptProcessorData', 'NAME')])),
        ret(l_node)]).

