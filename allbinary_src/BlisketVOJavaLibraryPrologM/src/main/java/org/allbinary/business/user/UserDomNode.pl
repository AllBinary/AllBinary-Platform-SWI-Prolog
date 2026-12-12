% Generated Code Do Not Modify

jclass('JcUserDomNode', 'JObject', ['JcDomNodeInterface'], [f_dataMappingInterface = null], [], 'org.allbinary.business.user', class).

jmethod('JcUserDomNode', s, jclinit, [],
    [nop]).

    
jmethod('JcUserDomNode', s, jnew, [l_dataMappingInterface],
    [ret(alloc('JcUserDomNode', jinit_JcUserDomNode, [l_dataMappingInterface], false))]).

jmethod('JcUserDomNode', i, jinit_JcUserDomNode, [l_dataMappingInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_dataMappingInterface), l_dataMappingInterface)]).

    
jmethod('JcUserDomNode', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        local(l_hashMap, send(fld(this, f_dataMappingInterface), jm_toHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_EMPTY_STRING])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENCRYPTION), l_EMPTY_STRING])),
        do(send(l_hashMap, jm_put, [sf('JcUserData', 'PASSWORD'), l_EMPTY_STRING])),
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcUserData', 'NAME'), l_hashMap]))]).

    
jmethod('JcUserDomNode', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUserDomNode', i, jm_view, [],
    [nop,
        ret(null)]).

