% Generated Code Do Not Modify

jclass('JcCssCustomizerView', 'JcHttpStoreComponentView', [], [f_logUtil_CssCustomizerView = null, f_styleValidationInterface = null], [], 'views.business.context.modules.storefront.customizer.includes.style.css', class).

jmethod('JcCssCustomizerView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcCssCustomizerView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCssCustomizerView', jinit_JcCssCustomizerView, [l_transformInfoInterface], false))]).

jmethod('JcCssCustomizerView', i, jinit_JcCssCustomizerView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_CssCustomizerView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCssCustomizerView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_styleValidationInterface)]))]).

    
jmethod('JcCssCustomizerView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_CssCustomizerView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

