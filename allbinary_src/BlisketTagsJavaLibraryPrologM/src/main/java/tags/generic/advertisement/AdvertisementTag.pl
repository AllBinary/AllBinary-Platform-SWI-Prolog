% Generated Code Do Not Modify

jclass('JcAdvertisementTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.generic.advertisement', class).

jmethod('JcAdvertisementTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcAdvertisementTag', s, jnew, [],
    [ret(alloc('JcAdvertisementTag', jinit_JcAdvertisementTag, [], false))]).

jmethod('JcAdvertisementTag', i, jinit_JcAdvertisementTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcAdvertisementTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Basic Ad View"])),
            do(send(this, jm_setObjectFile, ["views.generic.advertisement.ValidationView"])),
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

