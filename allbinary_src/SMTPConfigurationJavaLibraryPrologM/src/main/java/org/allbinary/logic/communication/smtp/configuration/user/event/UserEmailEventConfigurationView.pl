% Generated Code Do Not Modify

jclass('JcUserEmailEventConfigurationView', 'JObject', ['JcDomNodeInterface'], [f_userEmailEventConfigurationInterface = null], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventConfigurationView', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventConfigurationView', s, jnew, [l_node],
    [ret(alloc('JcUserEmailEventConfigurationView', jinit_JcUserEmailEventConfigurationView, [l_node], false))]).

jmethod('JcUserEmailEventConfigurationView', i, jinit_JcUserEmailEventConfigurationView, [l_node],
    [ret(overload(this, [jinit_JcUserEmailEventConfigurationView__1, jinit_JcUserEmailEventConfigurationView__2], [['L:JcNode'], ['L:JcUserEmailEventConfigurationInterface']], [l_node]))]).

jmethod('JcUserEmailEventConfigurationView', i, jinit_JcUserEmailEventConfigurationView__1, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_childNodeList, send(l_node, jm_getChildNodes, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_name, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcUserEmailEventConfigurationData', 'NAME'), l_childNodeList])),
        do(send(l_hashMap, jm_put, [sf('JcUserEmailEventConfigurationData', 'NAME'), l_name])),
        local(l_eventListenerClassPath, scall('JcDomNodeHelper', jm_getTextNodeValue, [sf('JcUserEmailEventConfigurationData', 'LISTENER_CLASSPATH'), l_childNodeList])),
        do(send(l_hashMap, jm_put, [sf('JcUserEmailEventConfigurationData', 'LISTENER_CLASSPATH'), l_eventListenerClassPath])),
        do(send(this, jm_setUserEmailEventConfigurationInterface, [new('JcUserEmailEventConfiguration', [l_hashMap])]))]).

    
jmethod('JcUserEmailEventConfigurationView', i, jinit_JcUserEmailEventConfigurationView__2, [l_userEmailEventConfigurationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setUserEmailEventConfigurationInterface, [l_userEmailEventConfigurationInterface]))]).

    
jmethod('JcUserEmailEventConfigurationView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_userEmailEventConfigurationMapping, new('JcUserEmailEventConfigurationMapping', [send(this, jm_getUserEmailEventConfigurationInterface, [])])),
        local(l_hashMap, send(l_userEmailEventConfigurationMapping, jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcUserEmailEventConfigurationData', 'NAME'), l_hashMap])),
        ret(l_node)]).

    
jmethod('JcUserEmailEventConfigurationView', i, jm_getUserEmailEventConfigurationInterface, [],
    [nop,
        ret(fld(this, f_userEmailEventConfigurationInterface))]).

    
jmethod('JcUserEmailEventConfigurationView', i, jm_setUserEmailEventConfigurationInterface, [l_userEmailEventConfigurationInterface],
    [nop,
        set(fld(this, f_userEmailEventConfigurationInterface), l_userEmailEventConfigurationInterface)]).

