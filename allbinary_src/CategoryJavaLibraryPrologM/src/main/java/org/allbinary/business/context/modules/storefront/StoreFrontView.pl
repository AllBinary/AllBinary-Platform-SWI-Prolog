% Generated Code Do Not Modify

jclass('JcStoreFrontView', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_storeFrontInterface = null], [], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFrontView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontView', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcStoreFrontView', jinit_JcStoreFrontView, [l_storeFrontInterface], false))]).

jmethod('JcStoreFrontView', i, jinit_JcStoreFrontView, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Constructing: StoreFrontView for: "), str(send(l_storeFrontInterface, jm_getName, []))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
        set(fld(this, f_storeFrontInterface), l_storeFrontInterface)]).

    
jmethod('JcStoreFrontView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_storeFrontInterface), jm_toHashMap, [])),
        local(l_storeFrontData, scall('JcStoreFrontData', jm_getInstance, [])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontData, f_CURRENTHOMEHOSTNAME), send(fld(this, f_storeFrontInterface), jm_getCurrentHomeHostName, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontData, f_CURRENTHOMEHOSTNAMEPATH), send(fld(this, f_storeFrontInterface), jm_getCurrentHomeHostNamePath, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontData, f_CURRENTHOSTNAME), send(fld(this, f_storeFrontInterface), jm_getCurrentHostName, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontData, f_CURRENTHOSTNAMEPATH), send(fld(this, f_storeFrontInterface), jm_getCurrentHostNamePath, [])])),
        do(send(l_hashMap, jm_put, [sf('JcBasketData', 'NAME'), send(fld(this, f_storeFrontInterface), jm_getBasketName, [])])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(l_storeFrontData, f_NAME), l_hashMap])),
        ret(l_node)]).

