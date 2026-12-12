% Generated Code Do Not Modify

jclass('JcHelperFactory', 'JObject', [], [f_logUtil = null], [], 'admin.taghelpers', class).

jmethod('JcHelperFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcHelperFactory', s, jnew, [],
    [ret(alloc('JcHelperFactory', jinit_JcHelperFactory, [], false))]).

jmethod('JcHelperFactory', i, jinit_JcHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcHelperFactory', s, jm_getInstance, [l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest],
    [ret(overload(static('JcHelperFactory'), [jm_getInstance__1, jm_getInstance__2], [['L:JcAbeClientInformationInterface', 'T', 'T', 'L:JcHashMap', 'L:JcHttpServletRequest'], ['L:JcAbeClientInformationInterface', 'T', 'T', 'L:JcHashMap', 'L:JcPageContext']], [l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest]))]).

jmethod('JcHelperFactory', s, jm_getInstance__1, [l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_httpServletRequest],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_params, newarr([2], null)),
            local(l_classes, newarr([2], null)),
            local(l_abeFactory, scall('JcAbeFactory', jm_getInstance, [])),
            set(idx(l_classes, 0), send(l_hashMap, jm_getClass, [])),
            set(idx(l_classes, 1), send(l_abeFactory, jm_getClass, [l_abeClientInformation, "javax.servlet.http.HttpServletRequest"])),
            set(idx(l_params, 0), l_hashMap),
            set(idx(l_params, 1), l_httpServletRequest),
            local(l_anyType, send(l_abeFactory, jm_getInstance, [l_abeClientInformation, l_className, l_classes, l_params])),
            ret(l_anyType)], [c(['JcLicensingException'], l_e, [
            local(l_error, cat(str(cat(str(cat(str("Failed To Get Instance Args: HashMap="), str(send(l_hashMap, jm_toString, [])))), str(" HttpServletRequest="))), str(l_httpServletRequest))),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [l_error, cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed To Get Instance"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [l_error, cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcHelperFactory', s, jm_getInstance__2, [l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_pageContext],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_params, newarr([2], null)),
            local(l_classes, newarr([2], null)),
            local(l_abeFactory, scall('JcAbeFactory', jm_getInstance, [])),
            set(idx(l_classes, 0), send(l_hashMap, jm_getClass, [])),
            set(idx(l_classes, 1), send(l_abeFactory, jm_getClass, [l_abeClientInformation, "javax.servlet.jsp.PageContext"])),
            set(idx(l_params, 0), l_hashMap),
            set(idx(l_params, 1), l_pageContext),
            local(l_anyType, send(l_abeFactory, jm_getInstance, [l_abeClientInformation, l_className, l_classes, l_params])),
            ret(l_anyType)], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_error, cat(str(cat(str(cat(str("Failed To Get Instance Args: HashMap="), str(send(l_hashMap, jm_toString, [])))), str(" PageContext="))), str(l_pageContext))),
                do(send(l_logUtil, jm_put, [l_error, cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcHelperFactory', s, jm_getInstance, [l_abeClientInformation, l_factoryName, l_className, l_hashMap, l_specialhashMap, l_pageContext],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_params, newarr([3], null)),
            local(l_classes, newarr([3], null)),
            local(l_abeFactory, scall('JcAbeFactory', jm_getInstance, [])),
            set(idx(l_classes, 0), send(l_hashMap, jm_getClass, [])),
            set(idx(l_classes, 1), send(l_specialhashMap, jm_getClass, [])),
            set(idx(l_classes, 2), send(l_abeFactory, jm_getClass, [l_abeClientInformation, "javax.servlet.jsp.PageContext"])),
            set(idx(l_params, 0), l_hashMap),
            set(idx(l_params, 1), l_specialhashMap),
            set(idx(l_params, 2), l_pageContext),
            local(l_anyType, send(l_abeFactory, jm_getInstance, [l_abeClientInformation, l_className, l_classes, l_params])),
            ret(l_anyType)], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_error, cat(str(cat(str(cat(str("Failed To Get Instance Args: HashMap="), str(send(l_hashMap, jm_toString, [])))), str(" PageContext="))), str(l_pageContext))),
                do(send(l_logUtil, jm_put, [l_error, cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcHelperFactory', s, jm_getInstance, [l_abeClientInformation, l_factoryName, l_className],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_anyType, send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, l_className])),
            ret(l_anyType)], [c(['JcLicensingException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), cat(str(l_factoryName), str("->HelperFactory")), "getInstance(String, String, HashMap, PageContext)", l_e]))], []),
            ret(null)])], none)]).

