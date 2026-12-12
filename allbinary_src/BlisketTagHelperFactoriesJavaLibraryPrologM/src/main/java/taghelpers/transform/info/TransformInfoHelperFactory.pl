% Generated Code Do Not Modify

jclass('JcTransformInfoHelperFactory', 'JcTagHelperFactory', [], [f_logUtil = null], [], 'taghelpers.transform.info', class).

jmethod('JcTransformInfoHelperFactory', s, jclinit, [],
    [nop,
        do(scall('JcTagHelperFactory', jclinit, []))]).

    
jmethod('JcTransformInfoHelperFactory', s, jnew, [],
    [ret(alloc('JcTransformInfoHelperFactory', jinit_JcTransformInfoHelperFactory, [], false))]).

jmethod('JcTransformInfoHelperFactory', i, jinit_JcTransformInfoHelperFactory, [],
    [nop,
        do(nv(this, 'JcTagHelperFactory', jinit_JcTagHelperFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTransformInfoHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcTransformInfoHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

