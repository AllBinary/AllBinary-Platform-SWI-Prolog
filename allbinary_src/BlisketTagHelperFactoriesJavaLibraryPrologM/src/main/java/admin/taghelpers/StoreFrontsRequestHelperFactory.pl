% Generated Code Do Not Modify

jclass('JcStoreFrontsRequestHelperFactory', 'JcTagHelperFactory', [], [f_logUtil = null], [], 'admin.taghelpers', class).

jmethod('JcStoreFrontsRequestHelperFactory', s, jclinit, [],
    [nop,
        do(scall('JcTagHelperFactory', jclinit, []))]).

    
jmethod('JcStoreFrontsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontsRequestHelperFactory', jinit_JcStoreFrontsRequestHelperFactory, [], false))]).

jmethod('JcStoreFrontsRequestHelperFactory', i, jinit_JcStoreFrontsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JcTagHelperFactory', jinit_JcTagHelperFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreFrontsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcStoreFrontsRequestHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

