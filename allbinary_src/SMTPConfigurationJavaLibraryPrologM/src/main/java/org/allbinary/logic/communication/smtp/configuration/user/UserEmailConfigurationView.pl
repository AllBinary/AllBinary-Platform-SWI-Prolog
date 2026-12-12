% Generated Code Do Not Modify

jclass('JcUserEmailConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_userEmailConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user', class).

jmethod('JcUserEmailConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcUserEmailConfigurationView', jinit_JcUserEmailConfigurationView, [l_node], false))]).

jmethod('JcUserEmailConfigurationView', i, jinit_JcUserEmailConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcUserEmailConfigurationView__1, jinit_JcUserEmailConfigurationView__2], [['L:JcNode'], ['L:JcUserEmailConfigurationInterface']], [l_node]))]).

jmethod('JcUserEmailConfigurationView', i, jinit_JcUserEmailConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_userEmailConfigurationInterface), new('JcUserEmailConfiguration', [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_userEmailEventsConfigurationNode, scall('JcDomSearchHelper', jm_getNodeNoThrow, [sf('JcUserEmailEventsConfigurationData', 'NAME'), l_childNodeList])),
        local(l_userEmailEventsConfigurationView, new('JcUserEmailEventsConfigurationView', [l_userEmailEventsConfigurationNode])),
        do(send(fld(this, f_userEmailConfigurationInterface), jm_setUserEmailEventsConfigurationInterface, [send(l_userEmailEventsConfigurationView, jm_getUserEmailEventsConfigurationInterface, [])]))]).

    
jmethod('JcUserEmailConfigurationView', i, jinit_JcUserEmailConfigurationView__2, [l_userEmailConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_userEmailConfigurationInterface), l_userEmailConfigurationInterface)]).

    
jmethod('JcUserEmailConfigurationView', i, jm_getEmailConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userEmailConfigurationInterface))]).

    
jmethod('JcUserEmailConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_emailConfigurationMapping, new('JcUserEmailConfigurationMapping', [fld(this, f_userEmailConfigurationInterface)])),
        local(l_hashMap, send(l_emailConfigurationMapping, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcUserEmailConfigurationData', 'NAME'), l_hashMap])),
        local(l_userEmailConfigurationInterface, send(this, jm_getEmailConfigurationInterface, [])),
        local(l_userEmailEventsConfigurationInterface, send(l_userEmailConfigurationInterface, jm_getUserEmailEventsConfigurationInterface, [])),
        local(l_userEmailEventsConfigurationView, new('JcUserEmailEventsConfigurationView', [l_userEmailEventsConfigurationInterface])),
        do(send(l_node, jm_appendChild, [send(l_userEmailEventsConfigurationView, jm_toXmlNode, [l_document])])),
        ret(l_node)]).

