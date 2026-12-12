% Generated Code Do Not Modify

jclass('JcStaticPagesEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.staticpages', class).

jmethod('JcStaticPagesEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcStaticPagesEntityFactory', 'instance'), new('JcStaticPagesEntityFactory', []))]).

    
jmethod('JcStaticPagesEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStaticPagesEntityFactory', 'instance'))]).

    
jmethod('JcStaticPagesEntityFactory', s, jnew, [],
    [ret(alloc('JcStaticPagesEntityFactory', jinit_JcStaticPagesEntityFactory, [], false))]).

jmethod('JcStaticPagesEntityFactory', i, jinit_JcStaticPagesEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStaticPagesEntityFactory', i, jm_getStaticPagesEntityInstance, [],
    [nop,
        try([
            ret(new('JcStaticPagesEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

