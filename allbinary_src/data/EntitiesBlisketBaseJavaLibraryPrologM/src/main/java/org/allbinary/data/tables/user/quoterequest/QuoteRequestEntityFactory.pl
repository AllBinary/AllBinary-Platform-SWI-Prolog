% Generated Code Do Not Modify

jclass('JcQuoteRequestEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.user.quoterequest', class).

jmethod('JcQuoteRequestEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcQuoteRequestEntityFactory', 'instance'), new('JcQuoteRequestEntityFactory', []))]).

    
jmethod('JcQuoteRequestEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcQuoteRequestEntityFactory', 'instance'))]).

    
jmethod('JcQuoteRequestEntityFactory', s, jnew, [],
    [ret(alloc('JcQuoteRequestEntityFactory', jinit_JcQuoteRequestEntityFactory, [], false))]).

jmethod('JcQuoteRequestEntityFactory', i, jinit_JcQuoteRequestEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcQuoteRequestEntityFactory', i, jm_getQuoteRequestEntityInstance, [],
    [nop,
        try([
            ret(new('JcQuoteRequestEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

