% Generated Code Do Not Modify

jclass('JcTaxAddressTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.address.shipping', class).

jmethod('JcTaxAddressTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcTaxAddressTag', s, jnew, [],
    [ret(alloc('JcTaxAddressTag', jinit_JcTaxAddressTag, [], false))]).

jmethod('JcTaxAddressTag', i, jinit_JcTaxAddressTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcTaxAddressTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.TaxValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'NEW')]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.NewValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.AddTaxValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0), [
                    do(send(this, jm_setName, ["Basic Shipping Address View"])),
                    do(send(this, jm_setObjectFile, ["views.generic.address.shipping.UpdateTaxValidationView"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

