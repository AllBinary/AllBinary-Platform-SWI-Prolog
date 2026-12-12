% Generated Code Do Not Modify

jclass('JcUniqueIdGenerator', 'JObject', ['JcIdGeneratorInterface'], [f_logUtil = null, f_idGeneratorEntity = null, f_name = null], ['EXT' = null], 'org.allbinary.data.generator', class).

jmethod('JcUniqueIdGenerator', s, jclinit, [],
    [nop,
        set(sf('JcUniqueIdGenerator', 'EXT'), ".unq")]).

    
jmethod('JcUniqueIdGenerator', s, jnew, [],
    [ret(alloc('JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [], false))]).

jmethod('JcUniqueIdGenerator', i, jinit_JcUniqueIdGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_idGeneratorEntity), scall('JcIdGeneratorEntityFactory', jm_getInstance, []))]).

    
jmethod('JcUniqueIdGenerator', i, jm_initialize, [l_value],
    [nop,
        try([
            local(l_vector, new('JcBasicArrayListD', [])),
            do(send(l_vector, jm_add, [fld(this, f_name)])),
            do(send(l_vector, jm_add, [send(l_value, jm_toString, [])])),
            do(send(fld(this, f_idGeneratorEntity), jm_insert, [l_vector]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "initialize", l_e]))], [])])], none)]).

    
jmethod('JcUniqueIdGenerator', i, jm_setFile, [l_filePathName, l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcUniqueIdGenerator', i, jm_getNext, [],
    [nop,
        try([
            local(l_idLong, send(fld(this, f_idGeneratorEntity), jm_get, [fld(this, f_name)])),
            local(l_newValue, bin(l, add, send(l_idLong, jm_longValue, []), 1)),
            do(send(fld(this, f_idGeneratorEntity), jm_update, [fld(this, f_name), l_newValue])),
            ret(send(l_idLong, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getNext", l_e]))], []),
            ret("Error")])], none)]).

