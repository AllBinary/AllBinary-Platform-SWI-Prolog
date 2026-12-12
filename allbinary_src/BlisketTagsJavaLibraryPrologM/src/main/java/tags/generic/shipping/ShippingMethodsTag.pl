% Generated Code Do Not Modify

jclass('JcShippingMethodsTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.shipping', class).

jmethod('JcShippingMethodsTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcShippingMethodsTag', s, jnew, [],
    [ret(alloc('JcShippingMethodsTag', jinit_JcShippingMethodsTag, [], false))]).

jmethod('JcShippingMethodsTag', i, jinit_JcShippingMethodsTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcShippingMethodsTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                do(send(this, jm_setName, ["Basic Shipping View"])),
                do(send(this, jm_setObjectFile, ["views.generic.shipping.ValidationView"])),
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

