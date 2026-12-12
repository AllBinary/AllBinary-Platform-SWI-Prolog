% Generated Code Do Not Modify

jclass('JcBillingAddressView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_BillingAddressView = null, f_request = null, f_streetAddress = null], [], 'views.generic.address.billing', class).

jmethod('JcBillingAddressView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcBillingAddressView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcBillingAddressView', jinit_JcBillingAddressView, [l_transformInfoInterface], false))]).

jmethod('JcBillingAddressView', i, jinit_JcBillingAddressView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_BillingAddressView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_request), send(send(this, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcBillingAddressView', i, jm_getRequest, [],
    [nop,
        ret(fld(this, f_request))]).

    
jmethod('JcBillingAddressView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_formNode, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'FORM')])),
            do(send(l_formNode, jm_appendChild, [send(fld(this, f_streetAddress), jm_toXmlNode, [l_document])])),
            ret(l_formNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_BillingAddressView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcBillingAddressView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this])),
        do(send(this, jm_addDomNodeInterface, [new('JcStatesView', [])]))]).

    
jmethod('JcBillingAddressView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_BillingAddressView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

