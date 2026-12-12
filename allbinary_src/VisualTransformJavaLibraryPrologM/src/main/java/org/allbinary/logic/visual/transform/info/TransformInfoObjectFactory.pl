% Generated Code Do Not Modify

jclass('JcTransformInfoObjectFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoObjectFactory', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoObjectFactory', 'instance'), new('JcTransformInfoObjectFactory', []))]).

    
jmethod('JcTransformInfoObjectFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoObjectFactory', 'instance'))]).

    
jmethod('JcTransformInfoObjectFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoObjectFactory', jinit_JcTransformInfoObjectFactory, [], false))]).

jmethod('JcTransformInfoObjectFactory', i, jinit_JcTransformInfoObjectFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoObjectFactory', i, jm_getInstance, [l_abeClientInformation, l_transformInfoInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Creating View: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
            local(l_params, newarr([1], null)),
            local(l_classes, newarr([1], null)),
            set(idx(l_classes, 0), cls('JcTransformInfoInterface')),
            set(idx(l_params, 0), l_transformInfoInterface),
            local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, send(l_transformInfoInterface, jm_getObjectFile, []), l_classes, l_params])),
            if(eq(l_anyType, null), [
                if(ne(l_transformInfoInterface, null), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nNo Such View Name: ")])),
                    do(send(l_stringBuffer, jm_append, [send(l_transformInfoInterface, jm_getName, [])])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nNo Such View Object: ")])),
                    do(send(l_stringBuffer, jm_append, [send(l_transformInfoInterface, jm_getObjectFile, [])])),
                    throw(new('JcException', [send(l_stringBuffer, jm_toString, [])]))], [
                    throw(new('JcException', ["No Such View Object since transformInfo is null"]))])], []),
            ret(l_anyType)], [c(['JcLicensingException'], l_e, [
            local(l_error, "Failed To Get Instance: "),
            if(ne(l_transformInfoInterface, null), [
                set(l_error, cat(str(l_error), str(send(l_transformInfoInterface, jm_getName, []))))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [l_error, this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed To Get Instance: "),
            if(ne(l_transformInfoInterface, null), [
                set(l_error, cat(str(l_error), str(send(l_transformInfoInterface, jm_getName, []))))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [l_error, this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

