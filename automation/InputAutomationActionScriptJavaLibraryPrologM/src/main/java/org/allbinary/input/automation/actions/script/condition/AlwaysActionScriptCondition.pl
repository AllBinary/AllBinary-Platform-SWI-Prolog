% Generated Code Do Not Modify

jclass('JcAlwaysActionScriptCondition', 'JcBasicProfileActionScriptCondition', ['JcAlwaysActionScriptConditionInterface'], [f_logUtil_AlwaysActionScriptCondition = null, f_alwaysActionScriptConditionJPanel = null, f_isOn = false], ['NAME' = null], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcAlwaysActionScriptCondition', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptCondition', jclinit, [])),
        set(sf('JcAlwaysActionScriptCondition', 'NAME'), "Always On/Off")]).

    
jmethod('JcAlwaysActionScriptCondition', s, jnew, [l_node],
    [ret(alloc('JcAlwaysActionScriptCondition', jinit_JcAlwaysActionScriptCondition, [l_node], false))]).

jmethod('JcAlwaysActionScriptCondition', i, jinit_JcAlwaysActionScriptCondition, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcAlwaysActionScriptCondition', 'NAME'), l_node])),
        set(fld(this, f_logUtil_AlwaysActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcAlwaysActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcAlwaysActionScriptConditionData', 'IS_ON')]), 0), [
                    local(l_booleanString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setIsOn, [send(l_booleanString, jm_booleanValue, [])]))], [
                    throw(new('JcException', ["Action Script Condition Unknown Node"]))])])], [
            throw(new('JcException', ["Action Script Condition Node Null"]))]),
        do(send(this, jm_init, []))]).

    
jmethod('JcAlwaysActionScriptCondition', s, jnew, [],
    [ret(alloc('JcAlwaysActionScriptCondition', jinit_JcAlwaysActionScriptCondition, [], false))]).

jmethod('JcAlwaysActionScriptCondition', i, jinit_JcAlwaysActionScriptCondition, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcAlwaysActionScriptCondition', 'NAME')])),
        set(fld(this, f_logUtil_AlwaysActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_init, [],
    [nop,
        set(fld(this, f_alwaysActionScriptConditionJPanel), new('JcAlwaysActionScriptConditionJPanel', [this]))]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_isIsOn, [],
    [nop,
        ret(fld(this, f_isOn))]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_setIsOn, [l_isOn],
    [nop,
        set(fld(this, f_isOn), l_isOn)]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_alwaysActionScriptConditionJPanel), jm_getAlwaysActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcAlwaysActionScriptConditionData', 'IS_ON'), str(send(this, jm_isIsOn, []))])),
        do(send(fld(this, f_logUtil_AlwaysActionScriptCondition), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document])),
        do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcAlwaysActionScriptConditionData', 'NAME'), send(this, jm_toHashMap, [])])])),
        ret(l_node)]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_shouldProcess, [l_frame],
    [nop,
        if(any([and(ne(l_frame, null), not(inst(l_frame, 'JcLong')))]), [ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_shouldProcess, [l_frame]))], []),
        if(send(this, jm_isIsOn, []), [
            ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_shouldProcess, [l_frame]))], []),
        ret(false)]).

    
jmethod('JcAlwaysActionScriptCondition', i, jm_log, [],
    [nop,
        do(send(fld(this, f_logUtil_AlwaysActionScriptCondition), jm_putF, [cat(str("Is On: "), str(send(this, jm_isIsOn, []))), this, "log"]))]).

