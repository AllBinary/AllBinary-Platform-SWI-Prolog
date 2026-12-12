% Generated Code Do Not Modify

jclass('JcValidatedViewHelperFactory', 'JcTagHelperFactory', [], [f_logUtil = null], [], 'taghelpers', class).

jmethod('JcValidatedViewHelperFactory', s, jclinit, [],
    [nop,
        do(scall('JcTagHelperFactory', jclinit, []))]).

    
jmethod('JcValidatedViewHelperFactory', s, jnew, [],
    [ret(alloc('JcValidatedViewHelperFactory', jinit_JcValidatedViewHelperFactory, [], false))]).

jmethod('JcValidatedViewHelperFactory', i, jinit_JcValidatedViewHelperFactory, [],
    [nop,
        do(nv(this, 'JcTagHelperFactory', jinit_JcTagHelperFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcValidatedViewHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcValidationViewHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

