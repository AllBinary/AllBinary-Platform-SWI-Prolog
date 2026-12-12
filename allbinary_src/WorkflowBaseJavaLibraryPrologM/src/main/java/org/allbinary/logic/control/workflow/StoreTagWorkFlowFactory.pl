% Generated Code Do Not Modify

jclass('JcStoreTagWorkFlowFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.control.workflow', class).

jmethod('JcStoreTagWorkFlowFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreTagWorkFlowFactory', 'instance'), new('JcStoreTagWorkFlowFactory', []))]).

    
jmethod('JcStoreTagWorkFlowFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreTagWorkFlowFactory', 'instance'))]).

    
jmethod('JcStoreTagWorkFlowFactory', s, jnew, [],
    [ret(alloc('JcStoreTagWorkFlowFactory', jinit_JcStoreTagWorkFlowFactory, [], false))]).

jmethod('JcStoreTagWorkFlowFactory', i, jinit_JcStoreTagWorkFlowFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreTagWorkFlowFactory', i, jm_getInstance, [l_abeClientInformation, l_propertiesHashMap, l_pageContext],
    [nop,
        try([
            local(l_workFlowClassName, send(l_propertiesHashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORY)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Creating WorkFlow: "])),
                do(send(l_stringBuffer, jm_append, [l_workFlowClassName])),
                do(send(l_stringBuffer, jm_append, ["->"])),
                do(send(l_stringBuffer, jm_append, [send(send(sf('JcStoreTagWorkFlowFactory', 'instance'), jm_getClass, []), jm_getName, [])])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)]))], []),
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
                do(send(l_stringBuffer, jm_append, ["Error Creating WorkFlow: "])),
                do(send(l_stringBuffer, jm_append, [l_workFlowClassName])),
                do(send(l_stringBuffer, jm_append, ["->"])),
                do(send(l_stringBuffer, jm_append, [send(send(sf('JcStoreTagWorkFlowFactory', 'instance'), jm_getClass, []), jm_getName, [])])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_workFlowClassName, send(l_propertiesHashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Error Creating WorkFlow: "])),
                do(send(l_stringBuffer, jm_append, [l_workFlowClassName])),
                do(send(l_stringBuffer, jm_append, ["->"])),
                do(send(l_stringBuffer, jm_append, [send(send(sf('JcStoreTagWorkFlowFactory', 'instance'), jm_getClass, []), jm_getName, [])])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

