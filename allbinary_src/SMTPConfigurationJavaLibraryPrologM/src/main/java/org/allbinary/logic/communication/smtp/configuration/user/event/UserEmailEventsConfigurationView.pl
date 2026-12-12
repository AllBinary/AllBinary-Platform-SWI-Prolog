% Generated Code Do Not Modify

jclass('JcUserEmailEventsConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_userEmailEventsConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventsConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventsConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcUserEmailEventsConfigurationView', jinit_JcUserEmailEventsConfigurationView, [l_node], false))]).

jmethod('JcUserEmailEventsConfigurationView', i, jinit_JcUserEmailEventsConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcUserEmailEventsConfigurationView__1, jinit_JcUserEmailEventsConfigurationView__2], [['L:JcNode'], ['L:JcUserEmailEventsConfigurationInterface']], [l_node]))]).

jmethod('JcUserEmailEventsConfigurationView', i, jinit_JcUserEmailEventsConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userEmailEventsConfigurationInterface), new('JcUserEmailEventsConfiguration', [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_emailEventConfigurationNodeVector, scall('JcDomSearchHelper', jm_getAllNodesNoThrow, [sf('JcUserEmailEventConfigurationData', 'NAME'), l_childNodeList])),
        local(l_size, send(l_emailEventConfigurationNodeVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userEmailConfigurationNode, send(l_emailEventConfigurationNodeVector, jm_get, [l_index])),
            local(l_userEmailEventConfigurationView, new('JcUserEmailEventConfigurationView', [l_userEmailConfigurationNode])),
            do(send(fld(this, f_userEmailEventsConfigurationInterface), jm_addUserEmailEventConfiguration, [send(l_userEmailEventConfigurationView, jm_getUserEmailEventConfigurationInterface, [])]))])]).

    
jmethod('JcUserEmailEventsConfigurationView', i, jinit_JcUserEmailEventsConfigurationView__2, [l_userEmailEventsConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userEmailEventsConfigurationInterface), l_userEmailEventsConfigurationInterface)]).

    
jmethod('JcUserEmailEventsConfigurationView', i, jm_getUserEmailEventsConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userEmailEventsConfigurationInterface))]).

    
jmethod('JcUserEmailEventsConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_userEmailConfigurationMapping, new('JcUserEmailEventsConfigurationMapping', [fld(this, f_userEmailEventsConfigurationInterface)])),
        local(l_node, send(l_document, jm_createElement, [sf('JcUserEmailEventsConfigurationData', 'NAME')])),
        local(l_emailEventHashMap, send(send(this, jm_getUserEmailEventsConfigurationInterface, []), jm_getEventConfigurationHashMap, [])),
        local(l_set, send(l_emailEventHashMap, jm_keySet, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Email Events Specified in file: "), str(send(l_set, jm_size, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        local(l_eventNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_eventNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_eventName, idx(l_eventNameArray, l_index)),
            local(l_userEmailEventsConfigurationInterface, send(l_emailEventHashMap, jm_get, [l_eventName])),
            local(l_userEmailEventConfigurationView, new('JcUserEmailEventConfigurationView', [l_userEmailEventsConfigurationInterface])),
            do(send(l_node, jm_appendChild, [send(l_userEmailEventConfigurationView, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

