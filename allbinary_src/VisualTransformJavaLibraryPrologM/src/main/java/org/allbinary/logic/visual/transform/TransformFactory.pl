% Generated Code Do Not Modify

jclass('JcTransformFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.logic.visual.transform', class).

jmethod('JcTransformFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformFactory', 'instance'), new('JcTransformFactory', []))]).

    
jmethod('JcTransformFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformFactory', 'instance'))]).

    
jmethod('JcTransformFactory', s, jnew, [],
    [ret(alloc('JcTransformFactory', jinit_JcTransformFactory, [], false))]).

jmethod('JcTransformFactory', i, jinit_JcTransformFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTransformFactory', i, jm_getInstance, [l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcAbeClientInformationInterface', 'T', 'L:JcTransformInfoInterface'], ['L:JcAbeClientInformationInterface', 'L:JcHashMap', 'L:JcPageContext']], [l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface]))]).

jmethod('JcTransformFactory', i, jm_getInstance__1, [l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Creating Transform: "), str(l_viewName)), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            local(l_ownerTransformInfoHttpInterface, l_ownerTransformInfoInterface),
            local(l_transformInfoEntity, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
            local(l_transformInfoInterface, send(l_transformInfoEntity, jm_get, [l_viewName, send(l_ownerTransformInfoHttpInterface, jm_getPropertiesHashMap, []), send(l_ownerTransformInfoHttpInterface, jm_getPageContext, [])])),
            if(eq(l_transformInfoInterface, null), [
                throw(new('JcException', [cat(str("No Such View In DB: "), str(l_viewName))]))], []),
            do(send(l_transformInfoInterface, jm_setChild, [])),
            local(l_anyType, send(scall('JcTransformInfoObjectFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_transformInfoInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Created Transform: "), str(l_viewName)), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            ret(l_anyType)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformFactory', i, jm_getInstance__2, [l_abeClientInformation, l_propertiesHashMap, l_pageContext],
    [nop,
        try([
            local(l_transformInfoData, scall('JcTransformInfoData', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Creating Transform: "), str(send(l_propertiesHashMap, jm_get, [fld(l_transformInfoData, f_NAME)]))), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            local(l_transformInfoEntity, scall('JcTransformInfoEntityBuilder', jm_getInstance, [])),
            local(l_transformInfoInterface, send(l_transformInfoEntity, jm_get, [send(l_propertiesHashMap, jm_get, [fld(l_transformInfoData, f_NAME)]), l_propertiesHashMap, l_pageContext])),
            if(ne(l_transformInfoInterface, null), [
                do(send(l_transformInfoInterface, jm_override, [l_propertiesHashMap]))], [
                set(l_transformInfoInterface, scall('JcTransformInfoHttpFactory', jm_getInstance, [l_propertiesHashMap, l_pageContext]))]),
            local(l_anyType, send(scall('JcTransformInfoObjectFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_transformInfoInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Created Transform: "), str(send(l_propertiesHashMap, jm_get, [fld(l_transformInfoData, f_NAME)]))), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
            ret(l_anyType)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failed To Get Instance: "])),
                do(send(l_stringBuffer, jm_append, [send(l_propertiesHashMap, jm_get, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME)])])),
                do(send(l_stringBuffer, jm_append, ["->TransformFactory"])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTransformFactory', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Creating Transform: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "getInstance(TransformInfoInterface)"]))], []),
            local(l_anyType, send(scall('JcTransformInfoObjectFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_transformInfoInterface])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Created Transform: "), str(send(l_transformInfoInterface, jm_getName, []))), this, "getInstance(TransformInfoInterface)"]))], []),
            ret(l_anyType)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(TransformInfoInterface)", l_e]))], []),
            throw(l_e)])], none)]).

