% Generated Code Do Not Modify

jclass('JcEmailServerConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_emailServerConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.server', class).

jmethod('JcEmailServerConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailServerConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcEmailServerConfigurationView', jinit_JcEmailServerConfigurationView, [l_node], false))]).

jmethod('JcEmailServerConfigurationView', i, jinit_JcEmailServerConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcEmailServerConfigurationView__1, jinit_JcEmailServerConfigurationView__2], [['L:JcNode'], ['L:JcEmailServerConfigurationInterface']], [l_node]))]).

jmethod('JcEmailServerConfigurationView', i, jinit_JcEmailServerConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_server, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcEmailServerConfigurationData', 'SERVER'), l_childNodeList])),
        local(l_accountName, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcEmailServerConfigurationData', 'ACCOUNT'), l_childNodeList])),
        local(l_password, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcEmailServerConfigurationData', 'PASSWORD'), l_childNodeList])),
        set(fld(this, f_emailServerConfigurationInterface), new('JcEmailServerConfiguration', [l_accountName, l_password, l_server]))]).

    
jmethod('JcEmailServerConfigurationView', i, jinit_JcEmailServerConfigurationView__2, [l_emailServerConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_emailServerConfigurationInterface), l_emailServerConfigurationInterface)]).

    
jmethod('JcEmailServerConfigurationView', i, jm_getEmailConfigurationInterface, [],
    [nop,
        ret(fld(this, f_emailServerConfigurationInterface))]).

    
jmethod('JcEmailServerConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_emailConfigurationMapping, new('JcEmailServerConfigurationMapping', [fld(this, f_emailServerConfigurationInterface)])),
        local(l_hashMap, send(l_emailConfigurationMapping, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNodeWithValueNodes, [l_document, sf('JcEmailServerConfigurationData', 'NAME'), l_hashMap])),
        ret(l_node)]).

