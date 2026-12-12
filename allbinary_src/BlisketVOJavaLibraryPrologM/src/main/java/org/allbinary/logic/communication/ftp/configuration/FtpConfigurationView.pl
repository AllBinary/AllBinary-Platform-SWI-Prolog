% Generated Code Do Not Modify

jclass('JcFtpConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_ftpConfigurationInterface = null], [], 'org.allbinary.logic.communication.ftp.configuration', class).

jmethod('JcFtpConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcFtpConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcFtpConfigurationView', jinit_JcFtpConfigurationView, [l_node], false))]).

jmethod('JcFtpConfigurationView', i, jinit_JcFtpConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcFtpConfigurationView__1, jinit_JcFtpConfigurationView__2], [['L:JcNode'], ['L:JcFtpConfigurationInterface']], [l_node]))]).

jmethod('JcFtpConfigurationView', i, jinit_JcFtpConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setFtpConfigurationInterface, [new('JcFtpConfiguration', [])])),
        local(l_chileNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_server, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcFtpConfigurationData', 'SERVER'), l_chileNodeList])),
        do(send(send(this, jm_getFtpConfigurationInterface, []), jm_setServer, [l_server])),
        local(l_userName, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcFtpConfigurationData', 'USERNAME'), l_chileNodeList])),
        do(send(send(this, jm_getFtpConfigurationInterface, []), jm_setUserName, [l_userName])),
        local(l_password, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcFtpConfigurationData', 'PASSWORD'), l_chileNodeList])),
        do(send(send(this, jm_getFtpConfigurationInterface, []), jm_setPassword, [l_password])),
        local(l_path, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcFtpConfigurationData', 'PATH'), l_chileNodeList])),
        do(send(send(this, jm_getFtpConfigurationInterface, []), jm_setPath, [l_path]))]).

    
jmethod('JcFtpConfigurationView', i, jinit_JcFtpConfigurationView__2, [l_ftpConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setFtpConfigurationInterface, [l_ftpConfigurationInterface]))]).

    
jmethod('JcFtpConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_ftpConfigurationMapping, new('JcFtpConfigurationMapping', [send(this, jm_getFtpConfigurationInterface, [])])),
        local(l_hashMap, send(l_ftpConfigurationMapping, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcFtpConfigurationData', 'NAME'), l_hashMap])),
        ret(l_node)]).

    
jmethod('JcFtpConfigurationView', i, jm_getFtpConfigurationInterface, [],
    [nop,
        ret(fld(this, f_ftpConfigurationInterface))]).

    
jmethod('JcFtpConfigurationView', i, jm_setFtpConfigurationInterface, [l_ftpConfigurationInterface],
    [nop,
        set(fld(this, f_ftpConfigurationInterface), l_ftpConfigurationInterface)]).

