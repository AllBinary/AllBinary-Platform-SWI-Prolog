% Generated Code Do Not Modify

jclass('JcBasicGroupItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.groups', class).

jmethod('JcBasicGroupItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicGroupItemsEntityFactory', 'instance'), new('JcBasicGroupItemsEntityFactory', []))]).

    
jmethod('JcBasicGroupItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicGroupItemsEntityFactory', 'instance'))]).

    
jmethod('JcBasicGroupItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcBasicGroupItemsEntityFactory', jinit_JcBasicGroupItemsEntityFactory, [], false))]).

jmethod('JcBasicGroupItemsEntityFactory', i, jinit_JcBasicGroupItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicGroupItemsEntityFactory', i, jm_getBasicGroupItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcBasicGroupItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

