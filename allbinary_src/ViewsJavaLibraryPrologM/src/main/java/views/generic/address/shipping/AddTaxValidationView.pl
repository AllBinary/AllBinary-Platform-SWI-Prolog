% Generated Code Do Not Modify

jclass('JcAddTaxValidationView', 'JcShippingAddressView', ['JcValidationComponentInterface'], [f_logUtil_AddTaxValidationView = null], [], 'views.generic.address.shipping', class).

jmethod('JcAddTaxValidationView', s, jclinit, [],
    [nop,
        do(scall('JcShippingAddressView', jclinit, []))]).

    
jmethod('JcAddTaxValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddTaxValidationView', jinit_JcAddTaxValidationView, [l_transformInfoInterface], false))]).

jmethod('JcAddTaxValidationView', i, jinit_JcAddTaxValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcShippingAddressView', jinit_JcShippingAddressView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddTaxValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAddTaxValidationView', i, jm_isValid, [],
    [nop,
        try([
            set(fld(this, f_streetAddress), new('JcStreetAddress', [send(this, jm_getRequest, [])])),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
            local(l_taxInterface, send(scall('JcTaxFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_storeFrontInterface])),
            if(eq(l_taxInterface, null), [
                ret(false)], []),
            if(eq(send(l_taxInterface, jm_isValid, [fld(this, f_streetAddress), l_storeFrontInterface]), false), [
                ret(false)], []),
            local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
            local(l_streetAddressList, send(l_billingAddressesEntity, jm_get, [])),
            if(eq(l_streetAddressList, null), [
                ret(false)], []),
            local(l_size, send(l_streetAddressList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_aStreetAddress, send(l_streetAddressList, jm_get, [l_index])),
                if(eq(send(send(l_aStreetAddress, jm_getName, []), jm_compareTo, [sf('JcShippingAddressData', 'TAX')]), 0), [
                    ret(false)], [])]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddTaxValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAddTaxValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getTransformInfoInterface, []), jm_getStoreName, [])])),
            local(l_taxInterface, send(scall('JcTaxFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), l_storeFrontInterface])),
            if(eq(l_taxInterface, null), [
                do(send(l_stringBuffer, jm_append, ["Unable to Load Tax Component<br/>"]))], [
                if(eq(send(l_taxInterface, jm_isValid, [fld(this, f_streetAddress), l_storeFrontInterface]), false), [
                    do(send(l_stringBuffer, jm_append, ["Unable to validate address with Tax Component<br/>"]))], [])]),
            local(l_billingAddressesEntity, new('JcShippingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
            local(l_streetAddressList, send(l_billingAddressesEntity, jm_get, [])),
            local(l_size, send(l_streetAddressList, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_aStreetAddress, send(l_streetAddressList, jm_get, [l_index])),
                if(eq(send(send(l_aStreetAddress, jm_getName, []), jm_compareTo, [sf('JcShippingAddressData', 'TAX')]), 0), [
                    do(send(l_stringBuffer, jm_append, ["Not a valid tax location<br/>"]))], [])]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddTaxValidationView), jm_put, ["Failed to create validateInfo", this, "validationInfo()", l_e]))], []),
            ret("Error Creating ValidationInfo")])], none)]).

    
jmethod('JcAddTaxValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddTaxValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddTaxValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcShippingAddressView', jm_getTransformInfoInterface, []))]).

