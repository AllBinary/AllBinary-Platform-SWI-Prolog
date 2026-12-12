% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptOutput', 'JcBasicProfileActionScriptProcessor', ['JcProfileActionScriptOutputInterface'], [], [], 'org.allbinary.input.automation.module.actions.script.condition.processors.output', class).

jmethod('JcBasicProfileActionScriptOutput', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptProcessor', jclinit, []))]).

    
jmethod('JcBasicProfileActionScriptOutput', s, jnew, [l_label, l_node],
    [ret(alloc('JcBasicProfileActionScriptOutput', jinit_JcBasicProfileActionScriptOutput, [l_label, l_node], false))]).

jmethod('JcBasicProfileActionScriptOutput', i, jinit_JcBasicProfileActionScriptOutput, [l_label, l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label, l_node]))]).

    
jmethod('JcBasicProfileActionScriptOutput', s, jnew, [l_label],
    [ret(alloc('JcBasicProfileActionScriptOutput', jinit_JcBasicProfileActionScriptOutput, [l_label], false))]).

jmethod('JcBasicProfileActionScriptOutput', i, jinit_JcBasicProfileActionScriptOutput, [l_label],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label]))]).

    
jmethod('JcBasicProfileActionScriptOutput', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptProcessor', jm_toXmlNode, [l_document]))], []),
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptOutputData', 'NAME')])),
        ret(l_node)]).

