% Generated Code Do Not Modify

jclass('JcGenericProfileDataWorkerType', 'JObject', ['JcGenericProfileDataWorkerTypeInterface'], [f_name = null], ['hashMap' = null, 'SAVED_CAPTURE' = null, 'SCREEN_CAPTURE' = null, 'COMPARISON' = null, 'MOTION' = null], 'org.allbinary.input.automation.module.generic.configuration.profile', class).

jmethod('JcGenericProfileDataWorkerType', s, jclinit, [],
    [nop,
        set(sf('JcGenericProfileDataWorkerType', 'hashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(sf('JcGenericProfileDataWorkerType', 'SAVED_CAPTURE'), sf('JcSavedCaptureGenericProfileDataWorkerType', 'SAVED_CAPTURE')),
        set(sf('JcGenericProfileDataWorkerType', 'SCREEN_CAPTURE'), new('JcGenericProfileDataWorkerType', [cat(str("Screen "), str(send(sf('JcInputImageType', 'CAPTURE'), jm_getName, [])))])),
        set(sf('JcGenericProfileDataWorkerType', 'COMPARISON'), new('JcGenericProfileDataWorkerType', [send(sf('JcInputImageType', 'COMPARISON'), jm_getName, [])])),
        set(sf('JcGenericProfileDataWorkerType', 'MOTION'), new('JcGenericProfileDataWorkerType', [send(sf('JcInputImageType', 'MOTION'), jm_getName, [])]))]).

    
jmethod('JcGenericProfileDataWorkerType', s, jnew, [l_name],
    [ret(alloc('JcGenericProfileDataWorkerType', jinit_JcGenericProfileDataWorkerType, [l_name], false))]).

jmethod('JcGenericProfileDataWorkerType', i, jinit_JcGenericProfileDataWorkerType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setName, [l_name])),
        do(send(sf('JcGenericProfileDataWorkerType', 'hashMap'), jm_put, [send(this, jm_getName, []), this]))]).

    
jmethod('JcGenericProfileDataWorkerType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcGenericProfileDataWorkerType', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcGenericProfileDataWorkerType', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createTextNode, [l_document, sf('JcGenericProfileDataWorkerData', 'NAME'), fld(this, f_name)])),
        ret(l_node)]).

    
jmethod('JcGenericProfileDataWorkerType', i, jm_toString, [],
    [nop,
        ret(cat(str("GenericProfileDataWorkerType: "), str(send(this, jm_getName, []))))]).

    
jmethod('JcGenericProfileDataWorkerType', s, jm_getInstance, [l_node],
    [nop,
        local(l_name, scall('JcDomNodeHelper', jm_getTextNodeValue, [l_node])),
        ret(send(sf('JcGenericProfileDataWorkerType', 'hashMap'), jm_get, [l_name]))]).

