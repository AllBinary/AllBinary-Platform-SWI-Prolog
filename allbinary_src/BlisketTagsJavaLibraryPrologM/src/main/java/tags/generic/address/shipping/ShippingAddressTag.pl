% Generated Code Do Not Modify

jclass('JcShippingAddressTag', 'JcStoreValidationTransformTag', [], [f_value = null], [], 'tags.generic.address.shipping', class).

jmethod('JcShippingAddressTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcShippingAddressTag', s, jnew, [],
    [ret(alloc('JcShippingAddressTag', jinit_JcShippingAddressTag, [], false))]).

jmethod('JcShippingAddressTag', i, jinit_JcShippingAddressTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcShippingAddressTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.ViewShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'EDIT')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.EditShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'NEW')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.NewShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.AddShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.DeleteShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcShippingAddressData', 'SELECT')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.SelectShippingAddressesView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcShippingAddressData', 'SETTOBILLINGADDRESS')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.SetShippingAddressesView"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])])])])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

