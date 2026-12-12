% Generated Code Do Not Modify

jclass('JcUniqueIdGenerator', 'JObject', ['JcIdGeneratorInterface'], [f_logUtil = null, f_newFile = null, f_id = 0], ['EXT' = null], 'org.allbinary.data.generator', class).

jmethod('JcUniqueIdGenerator', s, jclinit, [],
    [nop,
        set(sf('JcUniqueIdGenerator', 'EXT'), ".unq")]).

    
jmethod('JcUniqueIdGenerator', s, jnew, [],
    [ret(alloc('JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [], false))]).

jmethod('JcUniqueIdGenerator', i, jinit_JcUniqueIdGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_id), 0)]).

    
jmethod('JcUniqueIdGenerator', i, jm_initialize, [l_value],
    [nop,
        try([
            do(send(fld(this, f_newFile), jm_createNewFile, [])),
            local(l_idData, send(scall('JcDataOutputStreamFactory', jm_getInstance, []), jm_getInstanceForAbFile, [fld(this, f_newFile)])),
            do(send(l_idData, jm_writeLong, [l_value]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "initialize", l_e]))], [])])], none)]).

    
jmethod('JcUniqueIdGenerator', i, jm_setFile, [l_filePathName, l_name],
    [nop,
        set(fld(this, f_newFile), scall('JcAbFile', jm_createAbFile, [l_filePathName]))]).

    
jmethod('JcUniqueIdGenerator', i, jm_getNext, [],
    [nop,
        local(l_idData, null),
        local(l_idOutData, null),
        try([
            local(l_idFile, scall('JcAbFileInputStream', jm_createFromAbFile, [fld(this, f_newFile)])),
            set(l_idData, new('JcAbDataInputStream', [l_idFile])),
            set(fld(this, f_id), send(l_idData, jm_readLong, [])),
            local(l_idOutFile, scall('JcAbFileOutputStream', jm_createFromAbFile, [fld(this, f_newFile)])),
            set(l_idOutData, new('JcAbDataOutputStream', [l_idOutFile])),
            do(send(l_idOutData, jm_writeLong, [bin(l, add, fld(this, f_id), 1)])),
            local(l_idLong, fld(this, f_id)),
            ret(send(l_idLong, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "getNext", l_e]))], []),
            ret("Error")])], [
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_idData])),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_idOutData]))])]).

