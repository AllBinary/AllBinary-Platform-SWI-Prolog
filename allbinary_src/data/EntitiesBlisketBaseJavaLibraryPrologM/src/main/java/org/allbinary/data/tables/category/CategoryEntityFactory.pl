% Generated Code Do Not Modify

jclass('JcCategoryEntityFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.tables.category', class).

jmethod('JcCategoryEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcCategoryEntityFactory', 'instance'), new('JcCategoryEntityFactory', []))]).

    
jmethod('JcCategoryEntityFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCategoryEntityFactory', 'instance'))]).

    
jmethod('JcCategoryEntityFactory', s, jnew, [],
    [ret(alloc('JcCategoryEntityFactory', jinit_JcCategoryEntityFactory, [], false))]).

jmethod('JcCategoryEntityFactory', i, jinit_JcCategoryEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCategoryEntityFactory', i, jm_getCategoryEntityInstance, [],
    [nop,
        try([
            ret(new('JcCategoryEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getCategoryEntityInstance()", l_e]))], []),
            ret(null)])], none)]).

