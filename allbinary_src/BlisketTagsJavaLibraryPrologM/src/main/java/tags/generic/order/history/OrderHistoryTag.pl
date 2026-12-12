% Generated Code Do Not Modify

jclass('JcOrderHistoryTag', 'JcStoreValidationTransformTag', [], [f_logUtil_OrderHistoryTag = null, f_status = null], [], 'tags.generic.order.history', class).

jmethod('JcOrderHistoryTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcOrderHistoryTag', s, jnew, [],
    [ret(alloc('JcOrderHistoryTag', jinit_JcOrderHistoryTag, [], false))]).

jmethod('JcOrderHistoryTag', i, jinit_JcOrderHistoryTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, [])),
        set(fld(this, f_logUtil_OrderHistoryTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOrderHistoryTag', i, jm_setStatus, [l_value],
    [nop,
        set(fld(this, f_status), l_value)]).

    
jmethod('JcOrderHistoryTag', i, jm_setOrderStatus, [],
    [nop,
        try([
            local(l_anyType, send(new('JcOrderHistoryHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["setOrderStatus", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to view order table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_OrderHistoryTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setOrderStatus()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcOrderHistoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Basic Order History View"])),
            do(send(this, jm_setObjectFile, ["views.generic.order.history.ValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcOrderHistoryData', 'SETSTATUS')]), 0), [
                    do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcOrderHistoryData', 'STATUS'), fld(this, f_status)])),
                    do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_setOrderStatus, [])]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

