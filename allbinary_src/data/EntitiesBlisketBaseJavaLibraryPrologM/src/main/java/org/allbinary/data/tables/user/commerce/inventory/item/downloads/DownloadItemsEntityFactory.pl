% Generated Code Do Not Modify

jclass('JcDownloadItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.downloads', class).

jmethod('JcDownloadItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcDownloadItemsEntityFactory', 'instance'), new('JcDownloadItemsEntityFactory', []))]).

    
jmethod('JcDownloadItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDownloadItemsEntityFactory', 'instance'))]).

    
jmethod('JcDownloadItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcDownloadItemsEntityFactory', jinit_JcDownloadItemsEntityFactory, [], false))]).

jmethod('JcDownloadItemsEntityFactory', i, jinit_JcDownloadItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDownloadItemsEntityFactory', i, jm_getDownloadItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcDownloadItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

