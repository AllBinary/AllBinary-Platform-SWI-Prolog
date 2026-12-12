% Generated Code Do Not Modify

jclass('JcStoreFrontComponent', 'JcHttpStoreComponentView', [], [f_logUtil_StoreFrontComponent = null, f_newStoreFrontInterface = null], [], 'views.admin.storefront', class).

jmethod('JcStoreFrontComponent', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcStoreFrontComponent', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcStoreFrontComponent', jinit_JcStoreFrontComponent, [l_transformInfoInterface], false))]).

jmethod('JcStoreFrontComponent', i, jinit_JcStoreFrontComponent, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_StoreFrontComponent), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_newStoreFrontInterface), new('JcStoreFront', [send(send(this, jm_getPageContext, []), jm_getRequest, [])])),
        if(eq(send(fld(this, f_newStoreFrontInterface), jm_getName, []), null), [
            do(send(fld(this, f_newStoreFrontInterface), jm_setName, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))], [])]).

    
jmethod('JcStoreFrontComponent', i, jm_view, [],
    [nop,
        try([
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_StoreFrontComponent), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view", l_e]))], []),
            throw(l_e)])], none)]).

