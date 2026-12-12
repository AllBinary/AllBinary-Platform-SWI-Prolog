% Generated Code Do Not Modify

jclass('JcThemeCustomizerView', 'JcHttpStoreComponentView', [], [f_logUtil_ThemeCustomizerView = null, f_validationInterface = null], [], 'views.business.context.modules.storefront.customizer.includes.style.theme', class).

jmethod('JcThemeCustomizerView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcThemeCustomizerView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcThemeCustomizerView', jinit_JcThemeCustomizerView, [l_transformInfoInterface], false))]).

jmethod('JcThemeCustomizerView', i, jinit_JcThemeCustomizerView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ThemeCustomizerView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcThemeCustomizerView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_validationInterface)]))]).

    
jmethod('JcThemeCustomizerView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_ThemeCustomizerView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

