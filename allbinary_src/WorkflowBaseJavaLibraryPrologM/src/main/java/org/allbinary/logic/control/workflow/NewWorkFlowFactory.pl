% Generated Code Do Not Modify

jclass('JcNewWorkFlowFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.control.workflow', class).

jmethod('JcNewWorkFlowFactory', s, jclinit, [],
    [nop,
        set(sf('JcNewWorkFlowFactory', 'instance'), new('JcNewWorkFlowFactory', []))]).

    
jmethod('JcNewWorkFlowFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNewWorkFlowFactory', 'instance'))]).

    
jmethod('JcNewWorkFlowFactory', s, jnew, [],
    [ret(alloc('JcNewWorkFlowFactory', jinit_JcNewWorkFlowFactory, [], false))]).

jmethod('JcNewWorkFlowFactory', i, jinit_JcNewWorkFlowFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNewWorkFlowFactory', i, jm_getInstance, [l_abeClientInformation, l_hashMap, l_pageContext],
    [nop,
        try([
            local(l_className, send(l_hashMap, jm_get, [sf('JcDynamicObjectData', 'NAME')])),
            local(l_params, newarr([2], null)),
            local(l_classes, newarr([2], null)),
            set(idx(l_classes, 0), send(l_hashMap, jm_getClass, [])),
            set(idx(l_classes, 1), send(scall('JcAbeFactory', jm_getInstance, []), jm_getClass, [l_abeClientInformation, "javax.servlet.jsp.PageContext"])),
            set(idx(l_params, 0), l_hashMap),
            set(idx(l_params, 1), l_pageContext),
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

    
jmethod('JcNewWorkFlowFactory', i, jm_getInstance, [l_abeClientInformation, l_className],
    [nop,
        try([
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            if(and(ne(l_className, null), ne(send(l_className, jm_compareTo, [fld(l_stringUtil, f_EMPTY_STRING)]), 0)), [
                local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_className, null, null])),
                ret(new('JcWorkFlowWrapper', [l_anyType]))], [
                throw(new('JcException', ["No WorkFlow ClassName"]))])], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            throw(l_e)])], none)]).

