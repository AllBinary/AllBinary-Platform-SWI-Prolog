% Generated Code Do Not Modify

jclass('JcShippingAddressView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_ShippingAddressView = null, f_request = null, f_streetAddress = null], [], 'views.generic.address.shipping', class).

jmethod('JcShippingAddressView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcShippingAddressView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface], false))]).

jmethod('JcShippingAddressView', i, jinit_JcShippingAddressView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ShippingAddressView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        set(fld(this, f_request), send(send(l_httpTransformInfoInterface, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcShippingAddressView', i, jm_getRequest, [],
    [nop,
        ret(fld(this, f_request))]).

    
jmethod('JcShippingAddressView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_formNode, send(l_document, jm_createElement, [sf('JcStreetAddressData', 'FORM')])),
            do(send(l_formNode, jm_appendChild, [send(fld(this, f_streetAddress), jm_toXmlNode, [l_document])])),
            ret(l_formNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_ShippingAddressView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcShippingAddressView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this])),
        do(send(this, jm_addDomNodeInterface, [new('JcStatesView', [])]))]).

    
jmethod('JcShippingAddressView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_ShippingAddressView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

