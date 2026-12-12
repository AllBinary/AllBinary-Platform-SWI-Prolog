% Generated Code Do Not Modify

jclass('JcCustomLoaderTag', 'JcCustomTagSupport', [], [f_logUtil = null, f_command = null, f_webappPath = null, f_propertiesHashMap = null], [], 'admin.tags', class).

jmethod('JcCustomLoaderTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

    
jmethod('JcCustomLoaderTag', s, jnew, [],
    [ret(alloc('JcCustomLoaderTag', jinit_JcCustomLoaderTag, [], false))]).

jmethod('JcCustomLoaderTag', i, jinit_JcCustomLoaderTag, [],
    [nop,
        do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCustomLoaderTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcCustomLoaderTag', i, jm_setWebappPath, [l_value],
    [nop,
        set(fld(this, f_webappPath), l_value)]).

    
jmethod('JcCustomLoaderTag', i, jm_setCustomLoaderWebappPath, [],
    [nop,
        try([
            local(l_anyType, send(new('JcCustomLoaderHelperFactory', []), jm_getInstance, [fld(this, f_propertiesHashMap), fld(this, f_pageContext)])),
            local(l_helperClass, send(l_anyType, jm_getClass, [])),
            local(l_methodParams, arr([send(fld(this, f_webappPath), jm_getClass, [])])),
            local(l_methodArgs, arr([fld(this, f_webappPath)])),
            local(l_setMethod, send(l_helperClass, jm_getMethod, ["setWebappPath", l_methodParams])),
            do(send(l_setMethod, jm_invoke, [l_anyType, l_methodArgs]))], [c(['JcLicensingException'], l_e, [
            throw(l_e)]), c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setCustomLoaderWebappPath()", l_e]))], [])])], none)]).

    
jmethod('JcCustomLoaderTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            if(ne(fld(this, f_command), null), [
                set(fld(this, f_propertiesHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
                if(eq(send(fld(this, f_command), jm_compareTo, [sf('JcGLOBALS2', 'SET')]), 0), [
                    do(send(this, jm_setCustomLoaderWebappPath, []))], [])], []),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcCustomTagSupport', 'SKIP_BODY'))])], none)]).

