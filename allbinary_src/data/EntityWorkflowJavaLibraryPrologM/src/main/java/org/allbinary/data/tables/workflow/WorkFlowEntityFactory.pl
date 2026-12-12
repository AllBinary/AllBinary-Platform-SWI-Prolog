% Generated Code Do Not Modify

jclass('JcWorkFlowEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.workflow', class).

jmethod('JcWorkFlowEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcWorkFlowEntityFactory', 'instance'), new('JcWorkFlowEntityFactory', []))]).

    
jmethod('JcWorkFlowEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWorkFlowEntityFactory', 'instance'))]).

    
jmethod('JcWorkFlowEntityFactory', s, jnew, [],
    [ret(alloc('JcWorkFlowEntityFactory', jinit_JcWorkFlowEntityFactory, [], false))]).

jmethod('JcWorkFlowEntityFactory', i, jinit_JcWorkFlowEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcWorkFlowEntityFactory', i, jm_create2, [],
    [nop,
        try([
            ret(new('JcWorkFlowEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

