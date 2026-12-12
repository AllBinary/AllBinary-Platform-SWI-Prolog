% Generated Code Do Not Modify

jclass('JcCustomItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.customs', class).

jmethod('JcCustomItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcCustomItemsEntityFactory', 'instance'), new('JcCustomItemsEntityFactory', []))]).

    
jmethod('JcCustomItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCustomItemsEntityFactory', 'instance'))]).

    
jmethod('JcCustomItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcCustomItemsEntityFactory', jinit_JcCustomItemsEntityFactory, [], false))]).

jmethod('JcCustomItemsEntityFactory', i, jinit_JcCustomItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCustomItemsEntityFactory', i, jm_getCustomItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcCustomItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

