% Generated Code Do Not Modify

jclass('JcInventoryTag', 'JcTableTag', [], [f_storeName = null], [], 'admin.tags', class).

jmethod('JcInventoryTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcInventoryTag', s, jnew, [],
    [ret(alloc('JcInventoryTag', jinit_JcInventoryTag, [], false))]).

jmethod('JcInventoryTag', i, jinit_JcInventoryTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcInventoryHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcInventoryRequestHelperFactory', [])]))]).

    
jmethod('JcInventoryTag', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcInventoryTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    if(and(and(and(ne(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'BACKUP')]), 0), ne(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'RESTORE')]), 0)), ne(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_CREATE)]), 0)), ne(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DROP)]), 0)), [
                        local(l_parentTag, send(this, jm_getParent, [])),
                        do(send(scall('JcParentInventoryTagHelper', jm_getInstance, []), jm_isValid, [this, l_parentTag])),
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcAbTagData', 'PARENT'), l_parentTag])),
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)]))], []),
                    ret(sup(this, 'JcTableTag', jm_doStartTag, []))], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

