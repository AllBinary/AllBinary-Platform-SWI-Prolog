% Generated Code Do Not Modify

jclass('JcOrderTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_storeName = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcOrderTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcOrderTag', s, jnew, [],
    [ret(alloc('JcOrderTag', jinit_JcOrderTag, [], false))]).

jmethod('JcOrderTag', i, jinit_JcOrderTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOrderTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcOrderTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcOrderTag', i, jm_process, [],
    [nop,
        try([
            local(l_anyType, send(new('JcOrderHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_PROCESS), null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to Process Order: "),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcOrderTag', i, jm_setPaymentGateway, [],
    [nop,
        try([
            local(l_anyType, send(new('JcOrderHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["setPaymentGateway", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to setPaymentGateway for Order"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setPaymentGateway()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcOrderTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                do(send(fld(this, f_propertiesHashMap), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'PROCESS')]), 0), [
                    do(send(this, jm_process, []))], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])]), 0), [
                    if(eq(send(this, jm_setPaymentGateway, []), true), [
                        ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))], [])], [])])], []),
            ret(sf('JcTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

