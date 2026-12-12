% Generated Code Do Not Modify

jclass('JcUserEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.user', class).

jmethod('JcUserEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEntityFactory', s, jnew, [],
    [ret(alloc('JcUserEntityFactory', jinit_JcUserEntityFactory, [], false))]).

jmethod('JcUserEntityFactory', i, jinit_JcUserEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUserEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcUserEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "UserEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

