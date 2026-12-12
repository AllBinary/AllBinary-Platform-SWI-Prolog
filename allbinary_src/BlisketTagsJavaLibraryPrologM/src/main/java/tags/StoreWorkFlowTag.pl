% Generated Code Do Not Modify

jclass('JcStoreWorkFlowTag', 'JcHelperTag', [], [f_logUtil_StoreWorkFlowTag = null, f_viewName = null, f_viewFile = null], [], 'tags', class).

jmethod('JcStoreWorkFlowTag', s, jclinit, [],
    [nop,
        do(scall('JcHelperTag', jclinit, []))]).

    
jmethod('JcStoreWorkFlowTag', s, jnew, [],
    [ret(alloc('JcStoreWorkFlowTag', jinit_JcStoreWorkFlowTag, [], false))]).

jmethod('JcStoreWorkFlowTag', i, jinit_JcStoreWorkFlowTag, [],
    [nop,
        do(nv(this, 'JcHelperTag', jinit_JcHelperTag, [new('JcStoreTagWorkFlowHelperFactory', [])])),
        set(fld(this, f_logUtil_StoreWorkFlowTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_StoreWorkFlowTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcStoreWorkFlowTag', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_viewName), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcTransformInfoData', jm_getInstance, []), f_NAME), fld(this, f_viewName)]))]).

    
jmethod('JcStoreWorkFlowTag', i, jm_process, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_StoreWorkFlowTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_PROCESS)]))], []),
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_PROCESS), null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(send(l_result, jm_intValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StoreWorkFlowTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcStoreWorkFlowTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_StoreWorkFlowTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            do(send(this, jm_setHelper, [])),
            ret(send(this, jm_process, []))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcHelperTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcHelperTag', 'SKIP_BODY'))])], none)]).

