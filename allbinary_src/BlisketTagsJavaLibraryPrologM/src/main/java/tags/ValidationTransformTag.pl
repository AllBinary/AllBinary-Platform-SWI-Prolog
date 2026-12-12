% Generated Code Do Not Modify

jclass('JcValidationTransformTag', 'JcTransformTag', [], [f_logUtil_ValidationTransformTag = null, f_xslFile = null, f_logic = false], [], 'tags', class).

jmethod('JcValidationTransformTag', s, jclinit, [],
    [nop,
        do(scall('JcTransformTag', jclinit, []))]).

    
jmethod('JcValidationTransformTag', s, jnew, [],
    [ret(alloc('JcValidationTransformTag', jinit_JcValidationTransformTag, [], false))]).

jmethod('JcValidationTransformTag', i, jinit_JcValidationTransformTag, [],
    [nop,
        do(nv(this, 'JcTransformTag', jinit_JcTransformTag, [new('JcValidatedViewHelperFactory', [])])),
        set(fld(this, f_logUtil_ValidationTransformTag), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_logic), true)]).

    
jmethod('JcValidationTransformTag', i, jm_setXsl, [l_value],
    [nop,
        set(fld(this, f_xslFile), l_value),
        do(send(this, jm_setTemplateFile, [fld(this, f_xslFile)]))]).

    
jmethod('JcValidationTransformTag', i, jm_setLogic, [l_logic],
    [nop,
        set(fld(this, f_logic), l_logic)]).

    
jmethod('JcValidationTransformTag', i, jm_isValid, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_IS_VALID), null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(send(l_result, jm_booleanValue, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationTransformTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcValidationTransformTag', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_addressHelperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["validationInfo", null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ValidationTransformTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "validationInfo()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcValidationTransformTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                local(l_request, send(fld(this, f_pageContext), jm_getRequest, [])),
                do(send(l_stringBuffer, jm_append, ["ValidationViewTag Start For: "])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("\\nView FIle: ")])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
                do(send(l_stringBuffer, jm_append, [jesc("\\nRequest URI: ")])),
                do(send(l_stringBuffer, jm_append, [send(l_request, jm_getRequestURI, [])])),
                do(send(fld(this, f_logUtil_ValidationTransformTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            do(send(this, jm_setHelper, [])),
            if(send(this, jm_isValid, []), [
                do(sup(this, 'JcTransformTag', jm_doStartTag, [])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["View File: "])),
                    do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nLogic includes body if true=")])),
                    do(send(l_stringBuffer, jm_appendboolean, [fld(this, f_logic)])),
                    do(send(fld(this, f_logUtil_ValidationTransformTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                if(fld(this, f_logic), [
                    ret(sf('JcTransformTag', 'EVAL_BODY_INCLUDE'))], [
                    ret(sf('JcTransformTag', 'SKIP_BODY'))])], [
                do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_validationInfo, [])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                    local(l_stringBuffer, new('JcStringMaker', [])),
                    do(send(l_stringBuffer, jm_append, ["View File: "])),
                    do(send(l_stringBuffer, jm_append, [send(this, jm_getObjectFile, [])])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nisValid()=false")])),
                    do(send(l_stringBuffer, jm_append, [jesc("\\nLogic skips body if true=")])),
                    do(send(l_stringBuffer, jm_appendboolean, [fld(this, f_logic)])),
                    do(send(fld(this, f_logUtil_ValidationTransformTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
                if(fld(this, f_logic), [
                    ret(sf('JcTransformTag', 'SKIP_BODY'))], [
                    ret(sf('JcTransformTag', 'EVAL_BODY_INCLUDE'))])])], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTransformTag', 'SKIP_BODY'))])], none)]).

    
jmethod('JcValidationTransformTag', i, jm_doEndTag, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_ValidationTransformTag), jm_putF, ["Tag Ended", this, "doEndTag"]))], []),
        set(fld(this, f_logic), true),
        ret(sup(this, 'JcTransformTag', jm_doEndTag, []))]).

