% Generated Code Do Not Modify

jclass('JcStoreFrontsEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.context.module.storefronts', class).

jmethod('JcStoreFrontsEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontsEntityFactory', 'instance'), new('JcStoreFrontsEntityFactory', []))]).

    
jmethod('JcStoreFrontsEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontsEntityFactory', 'instance'))]).

    
jmethod('JcStoreFrontsEntityFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontsEntityFactory', jinit_JcStoreFrontsEntityFactory, [], false))]).

jmethod('JcStoreFrontsEntityFactory', i, jinit_JcStoreFrontsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreFrontsEntityFactory', i, jm_getStoreFrontsEntityInstance, [],
    [nop,
        try([
            ret(new('JcStoreFrontsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

