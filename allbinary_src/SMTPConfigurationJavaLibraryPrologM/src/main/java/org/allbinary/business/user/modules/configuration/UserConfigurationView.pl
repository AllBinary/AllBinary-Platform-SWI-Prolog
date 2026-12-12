% Generated Code Do Not Modify

jclass('JcUserConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_userConfigurationInterface = null], [], 'org.allbinary.business.user.modules.configuration', class).

jmethod('JcUserConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcUserConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcUserConfigurationView', jinit_JcUserConfigurationView, [l_node], false))]).

jmethod('JcUserConfigurationView', i, jinit_JcUserConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcUserConfigurationView__1, jinit_JcUserConfigurationView__2], [['L:JcNode'], ['L:JcUserConfigurationInterface']], [l_node]))]).

jmethod('JcUserConfigurationView', i, jinit_JcUserConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userConfigurationInterface), new('JcUserConfiguration', [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_emailConfigurationNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcUserEmailConfigurationData', 'NAME'), l_childNodeList])),
        local(l_userEmailConfigurationView, new('JcUserEmailConfigurationView', [l_emailConfigurationNode])),
        local(l_userEmailConfigurationInterface, send(l_userEmailConfigurationView, jm_getEmailConfigurationInterface, [])),
        do(send(fld(this, f_userConfigurationInterface), jm_setUserEmailConfigurationInterface, [l_userEmailConfigurationInterface])),
        local(l_timeCreatedNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED), l_childNodeList])),
        local(l_timeCreatedView, new('JcTimeCreatedView', [l_timeCreatedNode])),
        do(send(fld(this, f_userConfigurationInterface), jm_setTimeCreated, [send(l_timeCreatedView, jm_getTimeCreated, [])])),
        local(l_timeLastModifiedNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_childNodeList])),
        local(l_timeLastModifiedView, new('JcTimeLastModifiedView', [l_timeLastModifiedNode])),
        do(send(fld(this, f_userConfigurationInterface), jm_setTimeLastModified, [send(l_timeLastModifiedView, jm_getTimeLastModified, [])]))]).

    
jmethod('JcUserConfigurationView', i, jinit_JcUserConfigurationView__2, [l_userConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_userConfigurationInterface), l_userConfigurationInterface)]).

    
jmethod('JcUserConfigurationView', i, jm_getUserConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userConfigurationInterface))]).

    
jmethod('JcUserConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcUserConfigurationData', 'NAME')])),
        local(l_userEmailConfigurationView, new('JcUserEmailConfigurationView', [send(fld(this, f_userConfigurationInterface), jm_getUserEmailConfigurationInterface, [])])),
        do(send(l_node, jm_appendChild, [send(l_userEmailConfigurationView, jm_toXmlNode, [l_document])])),
        local(l_timeCreatedView, new('JcTimeCreatedView', [send(fld(this, f_userConfigurationInterface), jm_getTimeCreated, [])])),
        do(send(l_node, jm_appendChild, [send(l_timeCreatedView, jm_toXmlNode, [l_document])])),
        local(l_timeLastModifiedView, new('JcTimeLastModifiedView', [send(fld(this, f_userConfigurationInterface), jm_getTimeLastModified, [])])),
        do(send(l_node, jm_appendChild, [send(l_timeLastModifiedView, jm_toXmlNode, [l_document])])),
        ret(l_node)]).

