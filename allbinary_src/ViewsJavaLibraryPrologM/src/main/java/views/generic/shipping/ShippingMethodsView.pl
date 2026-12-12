% Generated Code Do Not Modify

jclass('JcShippingMethodsView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_ShippingMethodsView = null, f_shippingMethods = null, f_storeFrontInterface = null], [], 'views.generic.shipping', class).

jmethod('JcShippingMethodsView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcShippingMethodsView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcShippingMethodsView', jinit_JcShippingMethodsView, [l_transformInfoInterface], false))]).

jmethod('JcShippingMethodsView', i, jinit_JcShippingMethodsView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_ShippingMethodsView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
        set(fld(this, f_shippingMethods), new('JcShippingMethods', [fld(this, f_abeClientInformation), fld(this, f_storeFrontInterface)]))]).

    
jmethod('JcShippingMethodsView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_shippingMethodsNode, send(l_document, jm_createElement, [sf('JcShippingMethodsData', 'SHIPPINGMETHODSORDERSUMMARIES')])),
            local(l_order, send(send(this, jm_getWeblisketSession, []), jm_getOrder, [])),
            local(l_basket, send(send(send(this, jm_getWeblisketSession, []), jm_getOrder, []), jm_getBasket, [])),
            local(l_shippingAddressesEntityInterface, send(scall('JcShippingAddressesEntityFactory', jm_getInstance, []), jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
            local(l_streetAddress, send(l_shippingAddressesEntityInterface, jm_getDefault, [])),
            local(l_shippingVector, send(fld(this, f_shippingMethods), jm_get, [])),
            local(l_size, send(l_shippingVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_shippingMethodNode, send(l_document, jm_createElement, [sf('JcShippingMethodsData', 'SHIPPINGMETHODORDERSUMMARY')])),
                local(l_shipping, send(l_shippingVector, jm_get, [l_index])),
                local(l_shippingView, l_shipping),
                do(send(l_shippingMethodNode, jm_appendChild, [send(l_shippingView, jm_toXmlNode, [l_document])])),
                local(l_shippingCost, send(l_shipping, jm_getCost, [l_order])),
                local(l_subTotal, send(l_basket, jm_getSubTotal, [])),
                local(l_taxRate, send(send(scall('JcTaxFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), fld(this, f_storeFrontInterface)]), jm_getTaxRate, [l_streetAddress, fld(this, f_storeFrontInterface)])),
                local(l_tax, new('JcMoney', [])),
                local(l_total, new('JcMoney', [])),
                do(send(l_total, jm_add, [send(l_shippingCost, jm_toString, [])])),
                do(send(l_total, jm_add, [send(l_subTotal, jm_toString, [])])),
                do(send(l_tax, jm_add, [send(l_total, jm_toString, [])])),
                do(send(l_tax, jm_multiply, [l_taxRate])),
                do(send(l_total, jm_add, [send(l_tax, jm_toString, [])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodsData', 'SHIPPINGCOST'), send(l_shippingCost, jm_toString, [])])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodsData', 'TAXRATE'), send(l_taxRate, jm_toString, [])])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodsData', 'SUBTOTAL'), send(l_subTotal, jm_toString, [])])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodsData', 'TAX'), send(l_tax, jm_toString, [])])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcShippingMethodsData', 'TOTAL'), send(l_total, jm_toString, [])])])),
                do(send(l_shippingMethodNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcEntryData', jm_getInstance, []), f_DEFAULT), send(send(fld(this, f_shippingMethods), jm_getDefault, []), jm_getName, [])])])),
                do(send(l_shippingMethodsNode, jm_appendChild, [l_shippingMethodNode]))]),
            ret(l_shippingMethodsNode)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_ShippingMethodsView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcShippingMethodsView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [this]))]).

    
jmethod('JcShippingMethodsView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            local(l_error, "Failed to view ShippingMethods"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_ShippingMethodsView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            ret(l_error)])], none)]).

