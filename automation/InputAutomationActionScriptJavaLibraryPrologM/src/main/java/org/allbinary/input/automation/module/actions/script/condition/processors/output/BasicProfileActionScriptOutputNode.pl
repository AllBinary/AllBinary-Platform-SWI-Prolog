% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptOutputNode', 'JObject', [], [], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcBasicProfileActionScriptOutputNode', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicProfileActionScriptOutputNode', s, jnew, [l_node],
    [ret(alloc('JcBasicProfileActionScriptOutputNode', jinit_JcBasicProfileActionScriptOutputNode, [l_node], false))]).

jmethod('JcBasicProfileActionScriptOutputNode', i, jinit_JcBasicProfileActionScriptOutputNode, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionScriptOutputData', 'NAME'), send(l_node, jm_getChildNodes, [])]))]).

    
jmethod('JcBasicProfileActionScriptOutputNode', s, jnew, [],
    [ret(alloc('JcBasicProfileActionScriptOutputNode', jinit_JcBasicProfileActionScriptOutputNode, [], false))]).

jmethod('JcBasicProfileActionScriptOutputNode', i, jinit_JcBasicProfileActionScriptOutputNode, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicProfileActionScriptOutputNode', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptOutputData', 'NAME')])),
        ret(l_node)]).

