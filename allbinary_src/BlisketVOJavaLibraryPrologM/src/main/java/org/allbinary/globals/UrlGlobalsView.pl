% Generated Code Do Not Modify

jclass('JcUrlGlobalsView', 'JObject', ['JcDomNodeInterface'], [], [], 'org.allbinary.globals', class).

jmethod('JcUrlGlobalsView', s, jclinit, [],
    [nop]).

    
jmethod('JcUrlGlobalsView', s, jnew, [],
    [ret(alloc('JcUrlGlobalsView', jinit_JcUrlGlobalsView, [], false))]).

jmethod('JcUrlGlobalsView', i, jinit_JcUrlGlobalsView, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUrlGlobalsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [sf('JcUrlGlobalsData', 'WEBAPPPATH'), scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcUrlGlobalsData', 'NAME'), l_hashMap])),
        ret(l_node)]).

