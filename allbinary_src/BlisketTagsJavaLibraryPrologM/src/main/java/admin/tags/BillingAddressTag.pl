% Generated Code Do Not Modify

jclass('JcBillingAddressTag', 'JcTableTag', [], [f_logUtil_BillingAddressTag = null, f_value = null], [], 'admin.tags', class).

jmethod('JcBillingAddressTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcBillingAddressTag', s, jnew, [],
    [ret(alloc('JcBillingAddressTag', jinit_JcBillingAddressTag, [], false))]).

jmethod('JcBillingAddressTag', i, jinit_JcBillingAddressTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_BillingAddressTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcBillingAddressHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcBillingAddressHelperFactory', [])]))]).

    
jmethod('JcBillingAddressTag', i, jm_setValue, [l_value],
    [nop,
        set(fld(this, f_value), l_value)]).

    
jmethod('JcBillingAddressTag', i, jm_set, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBillingAddressHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["set", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to set billing Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_BillingAddressTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "set()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressTag', i, jm_setToShippingAddress, [],
    [nop,
        try([
            local(l_anyType, send(new('JcBillingAddressHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["setToShippingAddress", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to Set Billing address to Shipping Address"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_BillingAddressTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setToShippingAddress()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBillingAddressTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcBillingAddressData', 'SELECT')]), 0), [
                        do(send(this, jm_set, [])),
                        ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcBillingAddressData', 'SETTOSHIPPINGADDRESS')]), 0), [
                        do(send(this, jm_setToShippingAddress, []))], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

