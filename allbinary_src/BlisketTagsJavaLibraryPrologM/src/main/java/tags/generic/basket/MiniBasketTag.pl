% Generated Code Do Not Modify

jclass('JcMiniBasketTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.basket', class).

jmethod('JcMiniBasketTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcMiniBasketTag', s, jnew, [],
    [ret(alloc('JcMiniBasketTag', jinit_JcMiniBasketTag, [], false))]).

jmethod('JcMiniBasketTag', i, jinit_JcMiniBasketTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcMiniBasketTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Mini Basket View"])),
            do(send(this, jm_setObjectFile, ["views.generic.basket.mini.ValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

