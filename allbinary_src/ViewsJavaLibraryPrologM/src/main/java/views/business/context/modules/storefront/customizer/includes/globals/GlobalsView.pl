% Generated Code Do Not Modify

jclass('JcGlobalsView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_GlobalsView = null, f_globalsValidation = null], [], 'views.business.context.modules.storefront.customizer.includes.globals', class).

jmethod('JcGlobalsView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcGlobalsView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcGlobalsView', jinit_JcGlobalsView, [l_transformInfoInterface], false))]).

jmethod('JcGlobalsView', i, jinit_JcGlobalsView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_GlobalsView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_globalsValidation), new('JcGlobalsValidation', [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))]).

    
jmethod('JcGlobalsView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_globalsValidation)]))]).

    
jmethod('JcGlobalsView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            ret(send(fld(this, f_globalsValidation), jm_toXmlNode, [l_document]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_GlobalsView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcGlobalsView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_GlobalsView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

