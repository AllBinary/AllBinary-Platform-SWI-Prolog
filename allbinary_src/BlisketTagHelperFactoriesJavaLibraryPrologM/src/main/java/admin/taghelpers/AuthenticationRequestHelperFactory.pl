% Generated Code Do Not Modify

jclass('JcAuthenticationRequestHelperFactory', 'JcTagHelperFactory', [], [f_logUtil = null], [], 'admin.taghelpers', class).

jmethod('JcAuthenticationRequestHelperFactory', s, jclinit, [],
    [nop,
        do(scall('JcTagHelperFactory', jclinit, []))]).

    
jmethod('JcAuthenticationRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcAuthenticationRequestHelperFactory', jinit_JcAuthenticationRequestHelperFactory, [], false))]).

jmethod('JcAuthenticationRequestHelperFactory', i, jinit_JcAuthenticationRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JcTagHelperFactory', jinit_JcTagHelperFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance__1, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcAuthenticationRequestHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance__2, [l_hashMap, l_httpServletRequest],
    [nop,
        try([
            ret(new('JcAuthenticationRequestHelper', [l_hashMap, l_httpServletRequest]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

