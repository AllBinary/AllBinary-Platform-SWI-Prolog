% Generated Code Do Not Modify

jclass('JcStoreValidationTransformTag', 'JcValidationTransformTag', [], [f_logUtil_StoreValidationTransformTag = null, f_storeName_StoreValidationTransformTag = null], [], 'tags', class).

jmethod('JcStoreValidationTransformTag', s, jclinit, [],
    [nop,
        do(scall('JcValidationTransformTag', jclinit, []))]).

    
jmethod('JcStoreValidationTransformTag', s, jnew, [],
    [ret(alloc('JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, [], false))]).

jmethod('JcStoreValidationTransformTag', i, jinit_JcStoreValidationTransformTag, [],
    [nop,
        do(nv(this, 'JcValidationTransformTag', jinit_JcValidationTransformTag, [])),
        set(fld(this, f_logUtil_StoreValidationTransformTag), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreValidationTransformTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName_StoreValidationTransformTag), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName_StoreValidationTransformTag)]))]).

    
jmethod('JcStoreValidationTransformTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_StoreValidationTransformTag), jm_putF, ["Tag Start", this, fld(fld(this, f_tagStrings), f_DO_START_TAG)]))], []),
            ret(sup(this, 'JcValidationTransformTag', jm_doStartTag, []))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcValidationTransformTag', 'SKIP_BODY'))])], none)]).

