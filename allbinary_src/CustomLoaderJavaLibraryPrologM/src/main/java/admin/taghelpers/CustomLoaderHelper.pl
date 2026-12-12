% Generated Code Do Not Modify

jclass('JcCustomLoaderHelper', 'JObject', [], [f_logUtil = null, f_commonStrings = null], [], 'admin.taghelpers', class).

jmethod('JcCustomLoaderHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcCustomLoaderHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcCustomLoaderHelper', jinit_JcCustomLoaderHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcCustomLoaderHelper', i, jinit_JcCustomLoaderHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcCustomLoaderHelper', s, jnew, [],
    [ret(alloc('JcCustomLoaderHelper', jinit_JcCustomLoaderHelper, [], false))]).

jmethod('JcCustomLoaderHelper', i, jinit_JcCustomLoaderHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcCustomLoaderHelper', i, jm_getWebappPath, [],
    [nop,
        try([
            ret(scall('JcURLGLOBALS', jm_getWebappPath, []))], [c(['JcException'], l_e, [
            ret(null)])], none)]).

    
jmethod('JcCustomLoaderHelper', i, jm_setWebappPath, [l_path],
    [nop,
        try([
            local(l_urlGlobals, new('JcAppUrlGlobals', [])),
            do(send(l_urlGlobals, jm_setWebappPath, [l_path])),
            do(scall('JcURLGLOBALS', jm_init, [l_urlGlobals]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setWebappPath()", l_e]))], [])])], none)]).

