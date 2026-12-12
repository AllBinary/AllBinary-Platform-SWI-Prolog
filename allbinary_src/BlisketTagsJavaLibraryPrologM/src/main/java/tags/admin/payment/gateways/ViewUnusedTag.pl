% Generated Code Do Not Modify

jclass('JcViewUnusedTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.admin.payment.gateways', class).

jmethod('JcViewUnusedTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcViewUnusedTag', s, jnew, [],
    [ret(alloc('JcViewUnusedTag', jinit_JcViewUnusedTag, [], false))]).

jmethod('JcViewUnusedTag', i, jinit_JcViewUnusedTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcViewUnusedTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Validation User View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.payment.gateways.SelectNewValidationView"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

