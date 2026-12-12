% Generated Code Do Not Modify

jclass('JcXmlValidationTransformTag', 'JcTransformTag', [], [f_logUtil_XmlValidationTransformTag = null], [], 'tags', class).

jmethod('JcXmlValidationTransformTag', s, jclinit, [],
    [nop,
        do(scall('JcTransformTag', jclinit, []))]).

    
jmethod('JcXmlValidationTransformTag', s, jnew, [],
    [ret(alloc('JcXmlValidationTransformTag', jinit_JcXmlValidationTransformTag, [], false))]).

jmethod('JcXmlValidationTransformTag', i, jinit_JcXmlValidationTransformTag, [],
    [nop,
        do(nv(this, 'JcTransformTag', jinit_JcTransformTag, [])),
        set(fld(this, f_logUtil_XmlValidationTransformTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcXmlValidationTransformTag', i, jm_isValid, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_IS_VALID), null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_XmlValidationTransformTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcXmlValidationTransformTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setHelper, [])),
            if(send(this, jm_isValid, []), [
                do(sup(this, 'JcTransformTag', jm_doStartTag, [])),
                ret(fld(this, f_EVAL_BODY_INCLUDE))], [
                do(sup(this, 'JcTransformTag', jm_doStartTag, [])),
                ret(fld(this, f_SKIP_BODY))])], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformTag', 'SKIP_BODY'))])], none)]).

