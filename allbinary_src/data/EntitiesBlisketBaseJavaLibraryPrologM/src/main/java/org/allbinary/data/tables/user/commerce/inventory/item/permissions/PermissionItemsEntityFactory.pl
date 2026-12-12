% Generated Code Do Not Modify

jclass('JcPermissionItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.permissions', class).

jmethod('JcPermissionItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcPermissionItemsEntityFactory', 'instance'), new('JcPermissionItemsEntityFactory', []))]).

    
jmethod('JcPermissionItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPermissionItemsEntityFactory', 'instance'))]).

    
jmethod('JcPermissionItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcPermissionItemsEntityFactory', jinit_JcPermissionItemsEntityFactory, [], false))]).

jmethod('JcPermissionItemsEntityFactory', i, jinit_JcPermissionItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPermissionItemsEntityFactory', s, jm_getPermissionItemsEntityInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcPermissionItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "PermissionItemsEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

