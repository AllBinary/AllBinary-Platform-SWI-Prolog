% Generated Code Do Not Modify

jclass('JcPageView', 'JcHttpStoreComponentView', [], [f_logUtil_PageView = null], [], 'views.business.context.modules.storefront.customizer.generic.page', class).

jmethod('JcPageView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcPageView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcPageView', jinit_JcPageView, [l_transformInfoInterface], false))]).

jmethod('JcPageView', i, jinit_JcPageView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_PageView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_PageView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcPageView', i, jm_view, [],
    [nop,
        try([
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_PageView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

