% Generated Code Do Not Modify

jclass('JcTableTag', 'JcPropertiesTag', [], [f_logUtil_TableTag = null, f_enabled = null, f_tagHelperFactoryInterface = null, f_tagRequestHelperFactoryInterface = null, f_requestObject = null, f_current = null, f_total = null], [], 'admin.tags', class).

jmethod('JcTableTag', s, jclinit, [],
    [nop,
        do(scall('JcPropertiesTag', jclinit, []))]).

    
jmethod('JcTableTag', s, jnew, [],
    [ret(alloc('JcTableTag', jinit_JcTableTag, [], false))]).

jmethod('JcTableTag', i, jinit_JcTableTag, [],
    [nop,
        do(nv(this, 'JcPropertiesTag', jinit_JcPropertiesTag, [])),
        set(fld(this, f_logUtil_TableTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_TableTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcTableTag', i, jm_setIsSelected, [l_enabled],
    [nop,
        set(fld(this, f_enabled), l_enabled)]).

    
jmethod('JcTableTag', i, jm_isEnabled, [],
    [nop,
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_enabled)])), [
            if(or(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_enabled)]), eq(send(fld(this, f_enabled), jm_compareTo, ["on"]), 0)), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcTableTag', i, jm_setTagHelperFactory, [l_tagHelperFactoryInterface],
    [nop,
        set(fld(this, f_tagHelperFactoryInterface), l_tagHelperFactoryInterface)]).

    
jmethod('JcTableTag', i, jm_getTagHelperFactoryInterface, [],
    [nop,
        ret(fld(this, f_tagHelperFactoryInterface))]).

    
jmethod('JcTableTag', i, jm_setTagRequestHelperFactory, [l_tagHelperFactoryInterface],
    [nop,
        set(fld(this, f_tagRequestHelperFactoryInterface), l_tagHelperFactoryInterface)]).

    
jmethod('JcTableTag', i, jm_getTagRequestHelperFactoryInterface, [],
    [nop,
        ret(fld(this, f_tagRequestHelperFactoryInterface))]).

    
jmethod('JcTableTag', i, jm_setCurrent, [l_current],
    [nop,
        set(fld(this, f_current), l_current)]).

    
jmethod('JcTableTag', i, jm_getCurrent, [],
    [nop,
        ret(fld(this, f_current))]).

    
jmethod('JcTableTag', i, jm_setTotal, [l_total],
    [nop,
        set(fld(this, f_total), l_total)]).

    
jmethod('JcTableTag', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_total))]).

    
jmethod('JcTableTag', i, jm_drop, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["drop", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to drop table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_DROP), l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_create, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["create", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to create table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "create()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_restore, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["restore", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to restore backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "restore()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_backup, [],
    [nop,
        try([
            local(l_anyType, send(send(this, jm_getTagHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)])),
            local(l_addressHelperClass, send(l_anyType, jm_getClass, [])),
            local(l_method, send(l_addressHelperClass, jm_getMethod, ["backup", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to make backup"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_insert, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_requestObject), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["insert", null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_requestObject), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to insert"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_delete, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_requestObject), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, [fld(fld(this, f_commonStrings), f_delete), null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_requestObject), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_update, [],
    [nop,
        try([
            local(l_helperClass, send(fld(this, f_requestObject), jm_getClass, [])),
            local(l_method, send(l_helperClass, jm_getMethod, ["update", null])),
            local(l_result, send(l_method, jm_invoke, [fld(this, f_requestObject), null])),
            ret(l_result)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTableTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                local(l_request, send(fld(this, f_pageContext), jm_getRequest, [])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["TableTag Helper: "])),
                do(send(l_stringBuffer, jm_append, [send(send(send(this, jm_getTagHelperFactoryInterface, []), jm_getClass, []), jm_getName, [])])),
                do(send(l_stringBuffer, jm_append, [" Request URI: "])),
                do(send(l_stringBuffer, jm_append, [send(l_request, jm_getRequestURI, [])])),
                do(send(fld(this, f_logUtil_TableTag), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(ne(send(this, jm_getTagRequestHelperFactoryInterface, []), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                    do(send(fld(this, f_logUtil_TableTag), jm_putF, [cat(str("TableTag RequestHelper: "), str(send(send(send(this, jm_getTagRequestHelperFactoryInterface, []), jm_getClass, []), jm_getName, []))), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], [])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                    do(send(fld(this, f_logUtil_TableTag), jm_putF, ["TableTag RequestHelper: null", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], [])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_TableTag), jm_putF, [cat(str("TableTag this.getCommand(): "), str(send(this, jm_getCommand, []))), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    if(or(or(or(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcSqlStrings', jm_getInstance, []), f_INSERT_INTO)]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0)), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcSqlStrings', jm_getInstance, []), f_UPDATE)]), 0)), [
                        set(fld(this, f_requestObject), send(send(this, jm_getTagRequestHelperFactoryInterface, []), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)]))], []),
                    if(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcSqlStrings', jm_getInstance, []), f_INSERT_INTO)]), 0)), [
                        do(send(this, jm_insert, []))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                        do(send(this, jm_delete, []))], [
                        if(or(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0), eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(scall('JcSqlStrings', jm_getInstance, []), f_UPDATE)]), 0)), [
                        do(send(this, jm_update, []))], [])])]),
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'BACKUP')]), 0), [
                        local(l_output, send(this, jm_backup, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], []),
                        ret(sf('JcPropertiesTag', 'SKIP_BODY'))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'RESTORE')]), 0), [
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, ["current", send(this, jm_getCurrent, [])])),
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, ["total", send(this, jm_getTotal, [])])),
                        local(l_output, send(this, jm_restore, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], []),
                        ret(sf('JcPropertiesTag', 'SKIP_BODY'))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DROP)]), 0), [
                        local(l_output, send(this, jm_drop, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], []),
                        ret(sf('JcPropertiesTag', 'SKIP_BODY'))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_CREATE)]), 0), [
                        local(l_output, send(this, jm_create, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], []),
                        ret(sf('JcPropertiesTag', 'SKIP_BODY'))], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [
                        local(l_output, send(this, jm_insert, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                        local(l_output, send(this, jm_delete, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [
                        if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0), [
                        local(l_output, send(this, jm_update, [])),
                        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGEXTRAOUTPUT)]), [
                            do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [cat(str(l_output), str("<br />"))]))], [])], [])])])])])])])], [])], []),
            ret(sf('JcPropertiesTag', 'EVAL_BODY_INCLUDE'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcPropertiesTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcPropertiesTag', 'SKIP_BODY'))])], none)]).

