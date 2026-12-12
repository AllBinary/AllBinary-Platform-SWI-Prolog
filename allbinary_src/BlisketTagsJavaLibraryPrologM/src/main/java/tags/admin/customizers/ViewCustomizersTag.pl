% Generated Code Do Not Modify

jclass('JcViewCustomizersTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.admin.customizers', class).

jmethod('JcViewCustomizersTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcViewCustomizersTag', s, jnew, [],
    [ret(alloc('JcViewCustomizersTag', jinit_JcViewCustomizersTag, [], false))]).

jmethod('JcViewCustomizersTag', i, jinit_JcViewCustomizersTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcViewCustomizersTag', i, jm_doStartTag, [],
    [nop,
        try([
            do(send(this, jm_setName, ["Add Validation Customizers View"])),
            do(send(this, jm_setObjectFile, ["views.admin.customizers.CustomizersValidationView"])),
            ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

