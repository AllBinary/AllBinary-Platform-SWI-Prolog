% Generated Code Do Not Modify

jclass('JcPaymentTag', 'JcTableTag', [], [f_logUtil_PaymentTag = null, f_storeName = null, f_propertiesHashMap_PaymentTag = null], [], 'admin.tags', class).

jmethod('JcPaymentTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcPaymentTag', s, jnew, [],
    [ret(alloc('JcPaymentTag', jinit_JcPaymentTag, [], false))]).

jmethod('JcPaymentTag', i, jinit_JcPaymentTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_PaymentTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcPaymentHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcPaymentHelperFactory', [])]))]).

    
jmethod('JcPaymentTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcPaymentTag', i, jm_select, [],
    [nop,
        try([
            local(l_anyType, send(new('JcPaymentHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["select", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to select Payment"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_PaymentTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "selectPayment()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcPaymentTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                set(fld(this, f_propertiesHashMap_PaymentTag), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                do(send(fld(this, f_propertiesHashMap_PaymentTag), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(ne(send(this, jm_getCommand, []), null), [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcPaymentData', 'SELECT')]), 0), [
                        local(l_output, send(this, jm_select, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], []),
                        ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

