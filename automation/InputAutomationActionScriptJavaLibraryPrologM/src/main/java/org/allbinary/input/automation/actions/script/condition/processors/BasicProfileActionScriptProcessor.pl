% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptProcessor', 'JcProfileActionScriptItem', ['JcProfileActionScriptProcessorInterface'], [], [], 'org.allbinary.input.automation.actions.script.condition.processors', class).

jmethod('JcBasicProfileActionScriptProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProfileActionScriptItem', jclinit, []))]).

    
jmethod('JcBasicProfileActionScriptProcessor', s, jnew, [l_label, l_node],
    [ret(alloc('JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label, l_node], false))]).

jmethod('JcBasicProfileActionScriptProcessor', i, jinit_JcBasicProfileActionScriptProcessor, [l_label, l_node],
    [nop,
        do(nv(this, 'JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label, l_node]))]).

    
jmethod('JcBasicProfileActionScriptProcessor', s, jnew, [l_label],
    [ret(alloc('JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label], false))]).

jmethod('JcBasicProfileActionScriptProcessor', i, jinit_JcBasicProfileActionScriptProcessor, [l_label],
    [nop,
        do(nv(this, 'JcProfileActionScriptItem', jinit_JcProfileActionScriptItem, [l_label]))]).

    
jmethod('JcBasicProfileActionScriptProcessor', i, jm_actionPerformed, [l_actionEvent],
    [nop,
        do(sup(this, 'JcProfileActionScriptItem', jm_actionPerformed, [l_actionEvent])),
        if(eq(send(send(l_actionEvent, jm_getActionCommand, []), jm_compareTo, [sf('JcProfileActionScriptItem', 'DELETE')]), 0), [
            if(inst(send(this, jm_getParent, []), 'JcProfileActionScriptConditionInterface'), [
                local(l_profileActionScriptConditionInterface, send(this, jm_getParent, [])),
                do(send(l_profileActionScriptConditionInterface, jm_removeProcessor, [this])),
                do(send(send(scall('JcJTreeInterfaceFactory', jm_getInstance, []), jm_getJTreeInterface, []), jm_updateJTree, []))], [])], [])]).

    
jmethod('JcBasicProfileActionScriptProcessor', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGenericProfileActionScriptProcessorData', 'NAME')])),
        ret(l_node)]).

