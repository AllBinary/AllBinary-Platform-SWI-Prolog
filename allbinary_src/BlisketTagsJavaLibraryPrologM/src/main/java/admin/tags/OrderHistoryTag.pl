% Generated Code Do Not Modify

jclass('JcOrderHistoryTag', 'JcTableTag', [], [f_logUtil_OrderHistoryTag = null, f_status = null], [], 'admin.tags', class).

jmethod('JcOrderHistoryTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcOrderHistoryTag', s, jnew, [],
    [ret(alloc('JcOrderHistoryTag', jinit_JcOrderHistoryTag, [], false))]).

jmethod('JcOrderHistoryTag', i, jinit_JcOrderHistoryTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_OrderHistoryTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcOrderHistoryHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcOrderHistoryRequestHelperFactory', [])]))]).

    
jmethod('JcOrderHistoryTag', i, jm_setStatus, [l_value],
    [nop,
        set(fld(this, f_status), l_value)]).

    
jmethod('JcOrderHistoryTag', i, jm_setOrderStatus, [],
    [nop,
        try([
            local(l_request, send(fld(this, f_pageContext), jm_getRequest, [])),
            local(l_anyType, send(new('JcOrderHistoryRequestHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            if(eq(fld(this, f_status), null), [
                local(l_helperClass, send(l_anyType, jm_getClass, [])),
                local(l_method, send(l_helperClass, jm_getMethod, ["setOrderStatus", null])),
                local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
                ret(l_result)], [
                local(l_helperClass, send(l_anyType, jm_getClass, [])),
                local(l_methodParams, arr([send(fld(this, f_status), jm_getClass, [])])),
                local(l_method, send(l_helperClass, jm_getMethod, ["setOrderStatus", l_methodParams])),
                local(l_methodArgs, arr([fld(this, f_status)])),
                local(l_result, send(l_method, jm_invoke, [l_anyType, l_methodArgs])),
                ret(l_result)])], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to set Order Status"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_OrderHistoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setOrderStatus()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcOrderHistoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcOrderHistoryData', 'STATUS'), fld(this, f_status)])),
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcOrderHistoryData', 'SETSTATUS')]), 0), [
                        do(send(this, jm_setOrderStatus, []))], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

