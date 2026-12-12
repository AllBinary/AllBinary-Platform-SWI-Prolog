% Generated Code Do Not Modify

jclass('JcStoreFrontTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_storeName = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcStoreFrontTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcStoreFrontTag', s, jnew, [],
    [ret(alloc('JcStoreFrontTag', jinit_JcStoreFrontTag, [], false))]).

jmethod('JcStoreFrontTag', i, jinit_JcStoreFrontTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreFrontTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcStoreFrontTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcStoreFrontTag', i, jm_getCurrentLocation, [],
    [nop,
        try([
            local(l_anyType, send(new('JcStoreFrontHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["getCurrentLocation", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to retrieve current location"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getCurrentLocation()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontTag', i, jm_getCurrentHomeLocation, [],
    [nop,
        try([
            local(l_anyType, send(new('JcStoreFrontHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_method, send(send(l_anyType, jm_getClass, []), jm_getMethod, ["getCurrentHomeLocation", null])),
            local(l_result, send(l_method, jm_invoke, [l_anyType, null])),
            ret(l_result)], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            local(l_error, "Failed to retrieve current home location"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getCurrentHomeLocation()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcStoreFrontTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                do(send(fld(this, f_propertiesHashMap), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'GETCURRENTLOCATION')]), 0), [
                    do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_getCurrentLocation, [])]))], [
                    if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'GETCURRENTHOMELOCATION')]), 0), [
                    do(send(send(fld(this, f_pageContext), jm_getOut, []), jm_print, [send(this, jm_getCurrentHomeLocation, [])]))], [])])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

