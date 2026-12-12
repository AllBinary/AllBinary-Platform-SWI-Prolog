% Generated Code Do Not Modify

jclass('JcBasicProfileActionScriptInput', 'JcBasicProfileActionScriptProcessor', ['JcProfileActionScriptInputInterface'], [f_logUtil_BasicProfileActionScriptInput = null, f_inputRobotInterface = null, f_time = 0], [], 'org.allbinary.input.automation.actions.script.condition.processors.input', class).

jmethod('JcBasicProfileActionScriptInput', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptProcessor', jclinit, []))]).

    
jmethod('JcBasicProfileActionScriptInput', s, jnew, [l_label, l_node],
    [ret(alloc('JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [l_label, l_node], false))]).

jmethod('JcBasicProfileActionScriptInput', i, jinit_JcBasicProfileActionScriptInput, [l_label, l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label, l_node])),
        set(fld(this, f_logUtil_BasicProfileActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil_BasicProfileActionScriptInput), jm_putF, [cat(str(fld(fld(this, f_commonStrings), f_START)), str(l_label)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcGenericProfileActionScriptInputData', 'TYPE'), send(l_node, jm_getChildNodes, [])])),
        local(l_inputTypeString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_actionNode])),
        local(l_timeNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcGenericProfileActionScriptInputData', 'DELAY'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_timeNode, null), [
            local(l_delayString, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_timeNode])),
            do(send(this, jm_setTime, [send(scall('JcInteger', jm_valueOf, [l_delayString]), jm_intValue, [])]))], [
            do(send(this, jm_setTime, [0]))]),
        do(send(this, jm_setInputRobotInterface, [send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [l_inputTypeString])]))]).

    
jmethod('JcBasicProfileActionScriptInput', s, jnew, [l_label],
    [ret(alloc('JcBasicProfileActionScriptInput', jinit_JcBasicProfileActionScriptInput, [l_label], false))]).

jmethod('JcBasicProfileActionScriptInput', i, jinit_JcBasicProfileActionScriptInput, [l_label],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptProcessor', jinit_JcBasicProfileActionScriptProcessor, [l_label])),
        set(fld(this, f_logUtil_BasicProfileActionScriptInput), scall('JcLogUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil_BasicProfileActionScriptInput), jm_putF, [cat(str(fld(fld(this, f_commonStrings), f_START)), str(l_label)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_inputRobotFactory, scall('JcInputRobotFactory', jm_getInstance, [])),
        local(l_hashtable, send(l_inputRobotFactory, jm_get, [])),
        local(l_set, send(l_hashtable, jm_keySet, [])),
        local(l_iterator, send(l_set, jm_iterator, [])),
        do(send(this, jm_setInputRobotInterface, [send(l_inputRobotFactory, jm_get, [send(l_iterator, jm_next, [])])])),
        do(send(this, jm_setTime, [0]))]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_getTime, [],
    [nop,
        ret(fld(this, f_time))]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_setTime, [l_time],
    [nop,
        set(fld(this, f_time), l_time)]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_BasicProfileActionScriptInput_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcGenericProfileActionScriptInputData', 'TYPE'), send(send(this, jm_getInputRobotInterface, []), jm_getName, [])])),
        do(send(l_hashMap, jm_put, [sf('JcGenericProfileActionScriptInputData', 'DELAY'), str(send(this, jm_getTime, []))])),
        do(send(fld(this, f_logUtil_BasicProfileActionScriptInput), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptProcessor', jm_toXmlNode, [l_document]))], []),
        local(l_node, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcGenericProfileActionScriptInputData', 'NAME'), send(this, jm_BasicProfileActionScriptInput_toHashMap, [])])),
        ret(l_node)]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_setInputRobotInterface, [l_inputRobotInterface],
    [nop,
        set(fld(this, f_inputRobotInterface), l_inputRobotInterface)]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_getInputRobotInterface, [],
    [nop,
        ret(fld(this, f_inputRobotInterface))]).

    
jmethod('JcBasicProfileActionScriptInput', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicProfileActionScriptProcessor', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" Input Type: "])),
        if(ne(send(this, jm_getInputRobotInterface, []), null), [
            do(send(l_stringBuffer, jm_append, [send(send(this, jm_getInputRobotInterface, []), jm_getName, [])]))], [
            do(send(l_stringBuffer, jm_append, [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)]))]),
        do(send(l_stringBuffer, jm_append, [" Time: "])),
        do(send(l_stringBuffer, jm_appendlong, [conv(l, send(this, jm_getTime, []))])),
        ret(send(l_stringBuffer, jm_toString, []))]).

