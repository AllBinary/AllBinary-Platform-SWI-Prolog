% Generated Code Do Not Modify

jclass('JcModifyTag', 'JcHelperTag', [], [f_logUtil_ModifyTag = null], [], 'tags', class).

jmethod('JcModifyTag', s, jclinit, [],
    [nop,
        do(scall('JcHelperTag', jclinit, []))]).

    
jmethod('JcModifyTag', s, jnew, [l_tagHelperFactoryInterface],
    [ret(alloc('JcModifyTag', jinit_JcModifyTag, [l_tagHelperFactoryInterface], false))]).

jmethod('JcModifyTag', i, jinit_JcModifyTag, [l_tagHelperFactoryInterface],
    [nop,
        do(nv(this, 'JcHelperTag', jinit_JcHelperTag, [l_tagHelperFactoryInterface])),
        set(fld(this, f_logUtil_ModifyTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_ModifyTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcModifyTag', i, jm_insert, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["insert", null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to insert"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ModifyTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcModifyTag', i, jm_delete, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_delete), null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ModifyTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcModifyTag', i, jm_update, [],
    [nop,
        try([
            local(l_helperClass, send(send(this, jm_getHelper, []), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["update", null])),
            local(l_result, send(l_method, jm_invoke, [send(this, jm_getHelper, []), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_ModifyTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcModifyTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                local(l_request, send(fld(this, f_pageContext), jm_getRequest, [])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Command: "])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getCommand, [])])),
                do(send(l_stringBuffer, jm_append, [" Request URI: "])),
                do(send(l_stringBuffer, jm_append, [send(l_request, jm_getRequestURI, [])])),
                do(send(fld(this, f_logUtil_ModifyTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [], []),
            if(ne(send(this, jm_getCommand, []), null), [
                do(send(this, jm_setHelper, [])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_commonStrings, f_INSERT)]), 0), [
                    local(l_output, send(this, jm_insert, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_commonStrings, f_DELETE)]), 0), [
                    local(l_output, send(this, jm_delete, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(l_commonStrings, f_UPDATE)]), 0), [
                    local(l_output, send(this, jm_update, [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                        do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [])])])], []),
            ret(fld(this, f_EVAL_BODY_INCLUDE))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcHelperTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcHelperTag', 'SKIP_BODY'))])], none)]).

