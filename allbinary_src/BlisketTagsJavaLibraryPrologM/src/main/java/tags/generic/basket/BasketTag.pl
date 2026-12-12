% Generated Code Do Not Modify

jclass('JcBasketTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.basket', class).

jmethod('JcBasketTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcBasketTag', s, jnew, [],
    [ret(alloc('JcBasketTag', jinit_JcBasketTag, [], false))]).

jmethod('JcBasketTag', i, jinit_JcBasketTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcBasketTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Basic Basket View"])),
            do(send(this, jm_setObjectFile, ["views.generic.basket.ValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

