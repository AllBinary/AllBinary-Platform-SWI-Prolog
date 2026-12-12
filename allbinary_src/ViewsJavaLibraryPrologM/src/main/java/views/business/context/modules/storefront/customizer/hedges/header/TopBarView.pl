% Generated Code Do Not Modify

jclass('JcTopBarView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_TopBarView = null, f_heading = null], [], 'views.business.context.modules.storefront.customizer.hedges.header', class).

jmethod('JcTopBarView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcTopBarView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTopBarView', jinit_JcTopBarView, [l_transformInfoInterface], false))]).

jmethod('JcTopBarView', i, jinit_JcTopBarView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_TopBarView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTopBarView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcTopBarView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            ret(send(fld(this, f_heading), jm_toXmlNode, [l_document]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_TopBarView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcTopBarView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_TopBarView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

