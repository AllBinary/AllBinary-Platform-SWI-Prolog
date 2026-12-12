% Generated Code Do Not Modify

jclass('JcLogTableEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.log', class).

jmethod('JcLogTableEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcLogTableEntityFactory', 'instance'), new('JcLogTableEntityFactory', []))]).

    
jmethod('JcLogTableEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogTableEntityFactory', 'instance'))]).

    
jmethod('JcLogTableEntityFactory', s, jnew, [],
    [ret(alloc('JcLogTableEntityFactory', jinit_JcLogTableEntityFactory, [], false))]).

jmethod('JcLogTableEntityFactory', i, jinit_JcLogTableEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcLogTableEntityFactory', i, jm_getLogTableEntityInstance, [],
    [nop,
        try([
            ret(new('JcLogTableEntity', []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

