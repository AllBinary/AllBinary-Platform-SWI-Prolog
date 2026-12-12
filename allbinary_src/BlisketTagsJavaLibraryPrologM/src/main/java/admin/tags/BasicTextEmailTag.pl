% Generated Code Do Not Modify

jclass('JcBasicTextEmailTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_subject = null, f_body = null], [], 'admin.tags', class).

jmethod('JcBasicTextEmailTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcBasicTextEmailTag', s, jnew, [],
    [ret(alloc('JcBasicTextEmailTag', jinit_JcBasicTextEmailTag, [], false))]).

jmethod('JcBasicTextEmailTag', i, jinit_JcBasicTextEmailTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicTextEmailTag', i, jm_setSubject, [l_value],
    [nop,
        set(fld(this, f_subject), l_value)]).

    
jmethod('JcBasicTextEmailTag', i, jm_setBody, [l_value],
    [nop,
        set(fld(this, f_body), l_value)]).

    
jmethod('JcBasicTextEmailTag', i, jm_send, [],
    [nop,
        try([
            local(l_propertiesHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_propertiesHashMap, jm_put, ["Subject", fld(this, f_subject)])),
            do(send(l_propertiesHashMap, jm_put, ["Body", fld(this, f_body)])),
            local(l_anyType, send(new('JcBasicTextEmailHelperFactory', []), jm_getInstance, [l_propertiesHashMap, fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["send", null])),
            do(send(l_method, jm_invoke, [l_anyType, null])),
            ret("Email Sent")], [c(['JcException'], l_e, [
            local(l_error, "Failed to Send Email."),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "send()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcBasicTextEmailTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_send, [])])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

