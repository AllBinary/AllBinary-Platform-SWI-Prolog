% Generated Code Do Not Modify

jclass('JcTransformInfoHttpFactory', 'JObject', [], [], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoHttpFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoHttpFactory', jinit_JcTransformInfoHttpFactory, [], false))]).

jmethod('JcTransformInfoHttpFactory', i, jinit_JcTransformInfoHttpFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTransformInfoHttpFactory', s, jm_getInstance, [l_propertiesHashMap, l_pageContext],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_weblisketSession, new('JcWeblisketSession', [l_propertiesHashMap, l_pageContext])),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [send(l_weblisketSession, jm_getStoreName, [])])), [
                local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_weblisketSession, jm_getStoreName, [])])),
                if(ne(l_storeFrontInterface, null), [
                    ret(new('JcTransformInfoHttpStore', [l_storeFrontInterface, l_propertiesHashMap, l_pageContext]))], [
                    throw(new('JcException', [cat(str("No StoreFront with: "), str(send(l_weblisketSession, jm_getStoreName, [])))]))])], [
                ret(new('JcTransformInfoHttpContext', [l_propertiesHashMap, l_pageContext]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "TransformInfoFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

