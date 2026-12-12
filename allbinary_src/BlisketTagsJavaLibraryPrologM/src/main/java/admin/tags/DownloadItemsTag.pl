% Generated Code Do Not Modify

jclass('JcDownloadItemsTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcDownloadItemsTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcDownloadItemsTag', s, jnew, [],
    [ret(alloc('JcDownloadItemsTag', jinit_JcDownloadItemsTag, [], false))]).

jmethod('JcDownloadItemsTag', i, jinit_JcDownloadItemsTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcDownloadItemsHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcDownloadItemsRequestHelperFactory', [])]))]).

    
jmethod('JcDownloadItemsTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                if(ne(send(this, jm_getCommand, []), null), [
                    if(and(and(and(ne(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'BACKUP')]), 0), ne(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'RESTORE')]), 0)), ne(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_CREATE)]), 0)), ne(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DROP)]), 0)), [
                        local(l_parentTag, send(this, jm_getParent, [])),
                        do(send(scall('JcParentInventoryTagHelper', jm_getInstance, []), jm_isValid, [this, l_parentTag])),
                        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcAbTagData', 'PARENT'), l_parentTag]))], []),
                    ret(sup(this, 'JcTableTag', jm_doStartTag, []))], [])], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

