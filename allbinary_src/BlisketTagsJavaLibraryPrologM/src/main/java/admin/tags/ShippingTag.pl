% Generated Code Do Not Modify

jclass('JcShippingTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_storeName = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcShippingTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcShippingTag', s, jnew, [],
    [ret(alloc('JcShippingTag', jinit_JcShippingTag, [], false))]).

jmethod('JcShippingTag', i, jinit_JcShippingTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcShippingTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcShippingTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcShippingTag', i, jm_setShippingType, [],
    [nop,
        try([
            local(l_anyType, send(new('JcShippingHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["setShippingType", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to view Shipping Type"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setShippingType()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcShippingTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                do(send(fld(this, f_propertiesHashMap), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'SETSHIPPINGTYPE')]), 0), [
                    do(send(this, jm_setShippingType, []))], [])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

