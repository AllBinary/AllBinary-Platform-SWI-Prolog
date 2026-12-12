% Generated Code Do Not Modify

jclass('JcDbWorkFlowFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.control.workflow', class).

jmethod('JcDbWorkFlowFactory', s, jclinit, [],
    [nop,
        set(sf('JcDbWorkFlowFactory', 'instance'), new('JcDbWorkFlowFactory', []))]).

    
jmethod('JcDbWorkFlowFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDbWorkFlowFactory', 'instance'))]).

    
jmethod('JcDbWorkFlowFactory', s, jnew, [],
    [ret(alloc('JcDbWorkFlowFactory', jinit_JcDbWorkFlowFactory, [], false))]).

jmethod('JcDbWorkFlowFactory', i, jinit_JcDbWorkFlowFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDbWorkFlowFactory', i, jm_getInstance, [l_abeClientInformation, l_hashMap],
    [nop,
        try([
            local(l_className, send(l_hashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
            local(l_params, newarr([1], null)),
            local(l_classes, newarr([1], null)),
            set(idx(l_classes, 0), send(l_hashMap, jm_getClass, [])),
            set(idx(l_params, 0), l_hashMap),
            local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_className, l_classes, l_params])),
            ret(new('JcWorkFlowWrapper', [l_anyType]))], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getInstance(HashMap)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getInstance(HashMap)", l_e]))], []),
            throw(l_e)])], none)]).

