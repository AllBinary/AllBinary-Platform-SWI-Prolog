% Generated Code Do Not Modify

jclass('JcTagWorkFlowFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.control.workflow', class).

jmethod('JcTagWorkFlowFactory', s, jclinit, [],
    [nop,
        set(sf('JcTagWorkFlowFactory', 'instance'), new('JcTagWorkFlowFactory', []))]).

    
jmethod('JcTagWorkFlowFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTagWorkFlowFactory', 'instance'))]).

    
jmethod('JcTagWorkFlowFactory', s, jnew, [],
    [ret(alloc('JcTagWorkFlowFactory', jinit_JcTagWorkFlowFactory, [], false))]).

jmethod('JcTagWorkFlowFactory', i, jinit_JcTagWorkFlowFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTagWorkFlowFactory', i, jm_getInstance, [l_abeClientInformation, l_propertiesHashMap, l_pageContext],
    [nop,
        try([
            local(l_workFlowClassName, send(l_propertiesHashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
            local(l_params, newarr([2], null)),
            local(l_classes, newarr([2], null)),
            set(idx(l_classes, 0), send(l_propertiesHashMap, jm_getClass, [])),
            set(idx(l_classes, 1), send(scall('JcAbeFactory', jm_getInstance, []), jm_getClass, [l_abeClientInformation, "javax.servlet.jsp.PageContext"])),
            set(idx(l_params, 0), l_propertiesHashMap),
            set(idx(l_params, 1), l_pageContext),
            ret(send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_workFlowClassName, l_classes, l_params]))], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_workFlowClassName, send(l_propertiesHashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failed To Get Instance: "])),
                do(send(l_stringBuffer, jm_append, [l_workFlowClassName])),
                do(send(l_stringBuffer, jm_append, ["->"])),
                do(send(l_stringBuffer, jm_append, [send(send(sf('JcTagWorkFlowFactory', 'instance'), jm_getClass, []), jm_getName, [])])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_workFlowClassName, send(l_propertiesHashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Failed To Get Instance: "])),
                do(send(l_stringBuffer, jm_append, [l_workFlowClassName])),
                do(send(l_stringBuffer, jm_append, ["->"])),
                do(send(l_stringBuffer, jm_append, [send(send(sf('JcTagWorkFlowFactory', 'instance'), jm_getClass, []), jm_getName, [])])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

