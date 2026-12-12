% Generated Code Do Not Modify

jclass('JcStoreFrontsTag', 'JcTableTag', [], [f_logUtil_StoreFrontsTag = null], [], 'admin.tags', class).

jmethod('JcStoreFrontsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcStoreFrontsTag', s, jnew, [],
    [ret(alloc('JcStoreFrontsTag', jinit_JcStoreFrontsTag, [], false))]).

jmethod('JcStoreFrontsTag', i, jinit_JcStoreFrontsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_StoreFrontsTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcStoreFrontsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcStoreFrontsRequestHelperFactory', [])]))]).

    
jmethod('JcStoreFrontsTag', i, jm_generateSelect, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["generateSelect", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to generate storefronts select"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StoreFrontsTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateSelect()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsTag', i, jm_install, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagRequestHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["install", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to generate storefronts select"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StoreFrontsTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "generateSelect()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsTag', i, jm_sendStoreCreatedEmails, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagRequestHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["sendStoreCreatedEmails", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to send email"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_StoreFrontsTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "sendStoreCreatedEmails()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontsTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    local(l_storeFrontData, scall('JcStoreFrontData', jm_getInstance, [])),
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_storeFrontData, f_SELECT)]), 0), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_generateSelect, [])]))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_storeFrontData, f_INSTALL)]), 0), [
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, ["current", send(this, jm_getCurrent, [])])),
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, ["total", send(this, jm_getTotal, [])])),
                        if(eq(send(send(this, jm_getCurrent, []), jm_intValue, []), send(send(this, jm_getTotal, []), jm_intValue, [])), [
                            ret(sf('JcTagSupport', 'EVAL_BODY_INCLUDE'))], []),
                        do(send(this, jm_install, []))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_storeFrontData, f_INSTALL_COMPLETE)]), 0), [
                        do(send(this, jm_sendStoreCreatedEmails, []))], [
                        ret(sup(this, 'JcTableTag', jm_doStartTag, []))])])])], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

