% Generated Code Do Not Modify

jclass('JcQuoteRequestTag', 'JcTableTag', [], [f_logUtil_QuoteRequestTag = null, f_storeName = null], [], 'admin.tags', class).

jmethod('JcQuoteRequestTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcQuoteRequestTag', s, jnew, [],
    [ret(alloc('JcQuoteRequestTag', jinit_JcQuoteRequestTag, [], false))]).

jmethod('JcQuoteRequestTag', i, jinit_JcQuoteRequestTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        set(fld(this, f_logUtil_QuoteRequestTag), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcQuoteHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcQuoteRequestHelperFactory', [])]))]).

    
jmethod('JcQuoteRequestTag', i, jm_setStoreName, [l_storeName],
    [nop,
        set(fld(this, f_storeName), l_storeName)]).

    
jmethod('JcQuoteRequestTag', i, jm_email, [],
    [nop,
        try([
            local(l_anyType, send(new('JcQuoteHelperFactory', []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["email", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to send QuoteRequest emails"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_QuoteRequestTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "sendEmail()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcQuoteRequestTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, ["EMAIL"]), 0), [
                    do(send(this, jm_email, [])),
                    ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                    ret(sup(this, 'JcTableTag', jm_doStartTag, []))])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

