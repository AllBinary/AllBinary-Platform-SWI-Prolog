% Generated Code Do Not Modify

jclass('JcValidationView', 'JcBillingAddressesView', ['JcValidationComponentInterface'], [], [], 'views.generic.address.billing', class).

jmethod('JcValidationView', s, jclinit, [],
    [nop,
        do(scall('JcBillingAddressesView', jclinit, []))]).

    
jmethod('JcValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcValidationView', jinit_JcValidationView, [l_transformInfoInterface], false))]).

jmethod('JcValidationView', i, jinit_JcValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcBillingAddressesView', jinit_JcBillingAddressesView, [l_transformInfoInterface]))]).

    
jmethod('JcValidationView', i, jm_isValid, [],
    [nop,
        local(l_billingAddressesEntity, new('JcBillingAddressesEntity', [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
        set(fld(this, f_streetAddresses), send(l_billingAddressesEntity, jm_get, [])),
        if(eq(fld(this, f_streetAddresses), null), [
            ret(false)], []),
        if(cmp(lt, send(fld(this, f_streetAddresses), jm_size, []), 1), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcValidationView', i, jm_validationInfo, [],
    [nop,
        ret("No Billing Addresses to display.<br />")]).

    
jmethod('JcValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcBillingAddressesView', jm_getTransformInfoInterface, []))]).

