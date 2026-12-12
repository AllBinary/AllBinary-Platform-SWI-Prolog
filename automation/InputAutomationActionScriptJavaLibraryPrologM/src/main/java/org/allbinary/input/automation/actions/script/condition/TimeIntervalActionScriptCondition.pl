% Generated Code Do Not Modify

jclass('JcTimeIntervalActionScriptCondition', 'JcBasicProfileActionScriptCondition', ['JcTimeIntervalActionScriptConditionInterface'], [f_logUtil_TimeIntervalActionScriptCondition = null, f_timeIntervalActionScriptConditionJPanel = null, f_timeHelper = null], ['NAME' = null], 'org.allbinary.input.automation.actions.script.condition', class).

jmethod('JcTimeIntervalActionScriptCondition', s, jclinit, [],
    [nop,
        do(scall('JcBasicProfileActionScriptCondition', jclinit, [])),
        set(sf('JcTimeIntervalActionScriptCondition', 'NAME'), "Time Interval")]).

    
jmethod('JcTimeIntervalActionScriptCondition', s, jnew, [l_node],
    [ret(alloc('JcTimeIntervalActionScriptCondition', jinit_JcTimeIntervalActionScriptCondition, [l_node], false))]).

jmethod('JcTimeIntervalActionScriptCondition', i, jinit_JcTimeIntervalActionScriptCondition, [l_node],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcTimeIntervalActionScriptCondition', 'NAME'), l_node])),
        set(fld(this, f_logUtil_TimeIntervalActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        local(l_actionNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcTimeIntervalActionScriptConditionData', 'NAME'), send(l_node, jm_getChildNodes, [])])),
        if(ne(l_actionNode, null), [
            local(l_nodeList, send(l_actionNode, jm_getChildNodes, [])),
            for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                local(l_childNode, send(l_nodeList, jm_item, [l_index])),
                if(eq(send(send(l_childNode, jm_getNodeName, []), jm_compareTo, [sf('JcTimeIntervalActionScriptConditionData', 'TIME')]), 0), [
                    local(l_interval, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_childNode])),
                    do(send(this, jm_setTimeDelayHelper, [new('JcTimeDelayHelper', [scall('JcInteger', jm_valueOf, [l_interval])])]))], [
                    throw(new('JcException', ["Time Interval Action Script Condition Unknown Node"]))])])], [
            throw(new('JcException', ["Time Interval Action Script Condition Node Null"]))]),
        do(send(this, jm_init, []))]).

    
jmethod('JcTimeIntervalActionScriptCondition', s, jnew, [],
    [ret(alloc('JcTimeIntervalActionScriptCondition', jinit_JcTimeIntervalActionScriptCondition, [], false))]).

jmethod('JcTimeIntervalActionScriptCondition', i, jinit_JcTimeIntervalActionScriptCondition, [],
    [nop,
        do(nv(this, 'JcBasicProfileActionScriptCondition', jinit_JcBasicProfileActionScriptCondition, [sf('JcTimeIntervalActionScriptCondition', 'NAME')])),
        set(fld(this, f_logUtil_TimeIntervalActionScriptCondition), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTimeDelayHelper, [new('JcTimeDelayHelper', [0])])),
        do(send(this, jm_init, []))]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_init, [],
    [nop,
        set(fld(this, f_timeIntervalActionScriptConditionJPanel), new('JcTimeIntervalActionScriptConditionJPanel', [this]))]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_showDialog, [],
    [nop,
        do(send(send(fld(this, f_timeIntervalActionScriptConditionJPanel), jm_getTimeIntervalActionJDialog, []), jm_setVisible, [true]))]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcTimeIntervalActionScriptConditionData', 'TIME'), str(fld(fld(this, f_timeHelper), f_delay))])),
        do(send(fld(this, f_logUtil_TimeIntervalActionScriptCondition), jm_putF, [cat(str("HashMap: "), str(send(l_hashMap, jm_toString, []))), this, "toHashMap()"])),
        ret(l_hashMap)]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_toXmlNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document]))], []),
        local(l_node, sup(this, 'JcBasicProfileActionScriptCondition', jm_toXmlNode, [l_document])),
        do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcTimeIntervalActionScriptConditionData', 'NAME'), send(this, jm_toHashMap, [])])])),
        ret(l_node)]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_log, [],
    [nop,
        do(send(fld(this, f_logUtil_TimeIntervalActionScriptCondition), jm_putF, [cat(str("Time Interval: "), str(fld(fld(this, f_timeHelper), f_delay))), this, "log"]))]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_getTimeDelayHelper, [],
    [nop,
        ret(fld(this, f_timeHelper))]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_setTimeDelayHelper, [l_timeHelper],
    [nop,
        set(fld(this, f_timeHelper), l_timeHelper)]).

    
jmethod('JcTimeIntervalActionScriptCondition', i, jm_shouldProcess, [l_frame],
    [nop,
        if(any([and(ne(l_frame, null), not(inst(l_frame, 'JcLong')))]), [ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_shouldProcess, [l_frame]))], []),
        local(l_timeHelper, send(this, jm_getTimeDelayHelper, [])),
        if(send(l_timeHelper, jm_isTimeTNT, []), [
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            ret(sup(this, 'JcBasicProfileActionScriptCondition', jm_shouldProcess, [l_frame]))], []),
        ret(false)]).

