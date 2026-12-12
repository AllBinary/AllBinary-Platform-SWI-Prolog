% Generated Code Do Not Modify

jclass('JcShippingAddressesView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_ShippingAddressesView = null, f_request = null, f_streetAddressList = null], [], 'views.generic.address.shipping', class).

jmethod('JcShippingAddressesView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcShippingAddressesView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcShippingAddressesView', jinit_JcShippingAddressesView, [l_transformInfoInterface], false))]).

jmethod('JcShippingAddressesView', i, jinit_JcShippingAddressesView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ShippingAddressesView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_httpTransformInfoInterface, send(this, jm_getTransformInfoInterface, [])),
        set(fld(this, f_request), send(send(l_httpTransformInfoInterface, jm_getPageContext, []), jm_getRequest, []))]).

    
jmethod('JcShippingAddressesView', i, jm_getRequest, [],
    [nop,
        ret(fld(this, f_request))]).

    
jmethod('JcShippingAddressesView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_billingAddressesNode, send(l_document, jm_createElement, [sf('JcShippingAddressData', 'MULTIPLE')])),
            local(l_size, send(fld(this, f_streetAddressList), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_streetAddress, send(fld(this, f_streetAddressList), jm_get, [l_index])),
                do(send(l_billingAddressesNode, jm_appendChild, [send(l_streetAddress, jm_toXmlNode, [l_document])]))]),
            do(send(l_billingAddressesNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcStreetAddressData', 'NUMBEROFADDRESSES'), send(send(fld(this, f_streetAddressList), jm_size, []), jm_toString, [])])])),
            ret(l_billingAddressesNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_ShippingAddressesView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcShippingAddressesView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcShippingAddressesView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_ShippingAddressesView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

