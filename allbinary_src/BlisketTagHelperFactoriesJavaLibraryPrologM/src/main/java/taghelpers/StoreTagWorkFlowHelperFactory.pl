% Generated Code Do Not Modify

jclass('JcStoreTagWorkFlowHelperFactory', 'JcTagHelperFactory', [], [f_logUtil = null], [], 'taghelpers', class).

jmethod('JcStoreTagWorkFlowHelperFactory', s, jclinit, [],
    [nop,
        do(scall('JcTagHelperFactory', jclinit, []))]).

    
jmethod('JcStoreTagWorkFlowHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreTagWorkFlowHelperFactory', jinit_JcStoreTagWorkFlowHelperFactory, [], false))]).

jmethod('JcStoreTagWorkFlowHelperFactory', i, jinit_JcStoreTagWorkFlowHelperFactory, [],
    [nop,
        do(nv(this, 'JcTagHelperFactory', jinit_JcTagHelperFactory, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreTagWorkFlowHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        try([
            ret(new('JcStoreTagWorkFlowHelper', [l_hashMap, l_pageContext]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

