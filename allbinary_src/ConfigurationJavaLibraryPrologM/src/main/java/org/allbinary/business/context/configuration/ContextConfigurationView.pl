% Generated Code Do Not Modify

jclass('JcContextConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_contextConfigurationInterface = null], [], 'org.allbinary.business.context.configuration', class).

jmethod('JcContextConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcContextConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcContextConfigurationView', jinit_JcContextConfigurationView, [l_node], false))]).

jmethod('JcContextConfigurationView', i, jinit_JcContextConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcContextConfigurationView__1, jinit_JcContextConfigurationView__2], [['L:JcNode'], ['L:JcContextConfigurationInterface']], [l_node]))]).

jmethod('JcContextConfigurationView', i, jinit_JcContextConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        set(fld(this, f_contextConfigurationInterface), new('JcContextConfiguration', [])),
        local(l_emailConfigurationNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcEmailServerConfigurationData', 'NAME'), l_childNodeList])),
        local(l_emailServerConfigurationView, new('JcEmailServerConfigurationView', [l_emailConfigurationNode])),
        do(send(fld(this, f_contextConfigurationInterface), jm_setEmailServerConfigurationInterface, [send(l_emailServerConfigurationView, jm_getEmailConfigurationInterface, [])]))]).

    
jmethod('JcContextConfigurationView', i, jinit_JcContextConfigurationView__2, [l_contextConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_contextConfigurationInterface), l_contextConfigurationInterface)]).

    
jmethod('JcContextConfigurationView', i, jm_getContextConfigurationInterface, [],
    [nop,
        ret(fld(this, f_contextConfigurationInterface))]).

    
jmethod('JcContextConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcContextConfigurationData', jm_getInstance, []), f_NAME)])),
        local(l_emailServerConfigurationView, new('JcEmailServerConfigurationView', [send(send(this, jm_getContextConfigurationInterface, []), jm_getEmailServerConfigurationInterface, [])])),
        do(send(l_node, jm_appendChild, [send(l_emailServerConfigurationView, jm_toXmlNode, [l_document])])),
        ret(l_node)]).

