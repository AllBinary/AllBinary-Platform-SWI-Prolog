% Generated Code Do Not Modify

jclass('JcTransformStoreDocument', 'JcTransformHttpRequestDocument', [], [f_logUtil_TransformStoreDocument = null], [], 'org.allbinary.logic.visual.transform.data', class).

jmethod('JcTransformStoreDocument', s, jclinit, [],
    [nop,
        do(scall('JcTransformHttpRequestDocument', jclinit, []))]).

    
jmethod('JcTransformStoreDocument', s, jnew, [l_pageContext, l_weblisketSession],
    [ret(alloc('JcTransformStoreDocument', jinit_JcTransformStoreDocument, [l_pageContext, l_weblisketSession], false))]).

jmethod('JcTransformStoreDocument', i, jinit_JcTransformStoreDocument, [l_pageContext, l_weblisketSession],
    [nop,
        do(nv(this, 'JcTransformHttpRequestDocument', jinit_JcTransformHttpRequestDocument, [l_pageContext, l_weblisketSession])),
        set(fld(this, f_logUtil_TransformStoreDocument), scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_storeName, send(l_weblisketSession, jm_getStoreName, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_TransformStoreDocument), jm_putF, [cat(str("Using Session StoreName: "), str(l_storeName)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
            do(send(send(this, jm_getBaseNode, []), jm_appendChild, [send(scall('JcStoreFrontViewFactory', jm_getInstance, [l_storeName]), jm_toXmlNode, [send(this, jm_getDoc, [])])])),
            do(send(send(this, jm_getBaseNode, []), jm_appendChild, [send(new('JcRequestParams', [send(l_pageContext, jm_getRequest, [])]), jm_toXmlNode, [send(this, jm_getDoc, [])])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TransformStoreDocument), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformStoreDocument', s, jnew, [l_searchRequest],
    [ret(alloc('JcTransformStoreDocument', jinit_JcTransformStoreDocument, [l_searchRequest], false))]).

jmethod('JcTransformStoreDocument', i, jinit_JcTransformStoreDocument, [l_searchRequest],
    [nop,
        do(nv(this, 'JcTransformHttpRequestDocument', jinit_JcTransformHttpRequestDocument, [l_searchRequest])),
        set(fld(this, f_logUtil_TransformStoreDocument), scall('JcLogUtil', jm_getInstance, [])),
        try([
            do(send(send(this, jm_getBaseNode, []), jm_appendChild, [send(scall('JcStoreFrontViewFactory', jm_getInstance, [send(send(l_searchRequest, jm_getStoreFront, []), jm_getName, [])]), jm_toXmlNode, [send(this, jm_getDoc, [])])])),
            do(send(send(this, jm_getBaseNode, []), jm_appendChild, [send(send(l_searchRequest, jm_getParams, []), jm_getParamsNode, [send(this, jm_getDoc, [])])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TransformStoreDocument), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

