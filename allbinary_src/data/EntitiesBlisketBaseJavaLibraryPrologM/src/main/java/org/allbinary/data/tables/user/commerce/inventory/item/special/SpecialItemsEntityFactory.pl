% Generated Code Do Not Modify

jclass('JcSpecialItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.special', class).

jmethod('JcSpecialItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcSpecialItemsEntityFactory', 'instance'), new('JcSpecialItemsEntityFactory', []))]).

    
jmethod('JcSpecialItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSpecialItemsEntityFactory', 'instance'))]).

    
jmethod('JcSpecialItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcSpecialItemsEntityFactory', jinit_JcSpecialItemsEntityFactory, [], false))]).

jmethod('JcSpecialItemsEntityFactory', i, jinit_JcSpecialItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSpecialItemsEntityFactory', i, jm_getSpecialItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcSpecialItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

