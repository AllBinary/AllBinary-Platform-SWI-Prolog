% Generated Code Do Not Modify

jclass('JcOrderHistoryHelperFactory', 'JObject', [], [f_logUtil = null], [], 'taghelpers', class).

jmethod('JcOrderHistoryHelperFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderHistoryHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderHistoryHelperFactory', jinit_JcOrderHistoryHelperFactory, [], false))]).

jmethod('JcOrderHistoryHelperFactory', i, jinit_JcOrderHistoryHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOrderHistoryHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcOrderHistoryHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

