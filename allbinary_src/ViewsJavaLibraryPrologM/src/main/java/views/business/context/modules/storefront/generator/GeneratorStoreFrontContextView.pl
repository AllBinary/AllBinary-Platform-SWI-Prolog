% Generated Code Do Not Modify

jclass('JcGeneratorStoreFrontContextView', 'JcHttpStoreComponentView', [], [f_logUtil_GeneratorStoreFrontContextView = null], [], 'views.business.context.modules.storefront.generator', class).

jmethod('JcGeneratorStoreFrontContextView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcGeneratorStoreFrontContextView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcGeneratorStoreFrontContextView', jinit_JcGeneratorStoreFrontContextView, [l_transformInfoInterface], false))]).

jmethod('JcGeneratorStoreFrontContextView', i, jinit_JcGeneratorStoreFrontContextView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_GeneratorStoreFrontContextView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_GeneratorStoreFrontContextView), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcGeneratorStoreFrontContextView', i, jm_view, [l_group],
    [nop,
        local(l_result, send(scall('JcTransformsGeneratorUtil', jm_getInstance, []), jm_generateComponentsFromObjectConfig, [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, []), l_group])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPEXTRAOUTPUT)]), [
            ret(l_result)], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

    
jmethod('JcGeneratorStoreFrontContextView', i, jm_view, [],
    [nop,
        try([
            ret(send(this, jm_view, [fld(scall('JcTransformInfosData', jm_getInstance, []), f_ALL)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_GeneratorStoreFrontContextView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

