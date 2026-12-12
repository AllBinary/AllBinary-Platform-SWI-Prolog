% Generated Code Do Not Modify

jclass('JcInventoryEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item', class).

jmethod('JcInventoryEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcInventoryEntityFactory', 'instance'), new('JcInventoryEntityFactory', []))]).

    
jmethod('JcInventoryEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInventoryEntityFactory', 'instance'))]).

    
jmethod('JcInventoryEntityFactory', s, jnew, [],
    [ret(alloc('JcInventoryEntityFactory', jinit_JcInventoryEntityFactory, [], false))]).

jmethod('JcInventoryEntityFactory', i, jinit_JcInventoryEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInventoryEntityFactory', i, jm_getInventoryEntityInstance, [],
    [nop,
        try([
            ret(new('JcInventoryEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getInventoryEntityInstance()", l_e]))], []),
            ret(null)])], none)]).

