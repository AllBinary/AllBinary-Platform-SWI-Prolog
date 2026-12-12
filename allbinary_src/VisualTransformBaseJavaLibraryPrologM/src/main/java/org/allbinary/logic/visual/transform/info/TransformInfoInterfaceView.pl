% Generated Code Do Not Modify

jclass('JcTransformInfoInterfaceView', 'JObject', ['JcDomNodeInterface'], [f_transformInfoInterface = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoInterfaceView', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoInterfaceView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTransformInfoInterfaceView', jinit_JcTransformInfoInterfaceView, [l_transformInfoInterface], false))]).

jmethod('JcTransformInfoInterfaceView', i, jinit_JcTransformInfoInterfaceView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcTransformInfoInterfaceView', i, jm_toXmlNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), send(fld(this, f_transformInfoInterface), jm_toHashMap, [])]))]).

