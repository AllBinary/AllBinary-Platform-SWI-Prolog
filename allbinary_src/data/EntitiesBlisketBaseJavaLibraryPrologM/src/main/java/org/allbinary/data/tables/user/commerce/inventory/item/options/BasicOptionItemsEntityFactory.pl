% Generated Code Do Not Modify

jclass('JcBasicOptionItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.options', class).

jmethod('JcBasicOptionItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicOptionItemsEntityFactory', 'instance'), new('JcBasicOptionItemsEntityFactory', []))]).

    
jmethod('JcBasicOptionItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicOptionItemsEntityFactory', 'instance'))]).

    
jmethod('JcBasicOptionItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcBasicOptionItemsEntityFactory', jinit_JcBasicOptionItemsEntityFactory, [], false))]).

jmethod('JcBasicOptionItemsEntityFactory', i, jinit_JcBasicOptionItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicOptionItemsEntityFactory', i, jm_getBasicOptionItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcBasicOptionItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

