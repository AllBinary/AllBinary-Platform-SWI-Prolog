% Generated Code Do Not Modify

jclass('JcXmlOptionItemsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.commerce.inventory.item.options', class).

jmethod('JcXmlOptionItemsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcXmlOptionItemsEntityFactory', 'instance'), new('JcXmlOptionItemsEntityFactory', []))]).

    
jmethod('JcXmlOptionItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcXmlOptionItemsEntityFactory', 'instance'))]).

    
jmethod('JcXmlOptionItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcXmlOptionItemsEntityFactory', jinit_JcXmlOptionItemsEntityFactory, [], false))]).

jmethod('JcXmlOptionItemsEntityFactory', i, jinit_JcXmlOptionItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcXmlOptionItemsEntityFactory', i, jm_getXmlOptionItemsEntityInstance, [],
    [nop,
        try([
            ret(new('JcXmlOptionItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

