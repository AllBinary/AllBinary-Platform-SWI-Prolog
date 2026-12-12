% Generated Code Do Not Modify

jclass('JcWeblisketFinder', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_subDirectory = null], ['instance' = null, 'KEY' = null], 'org.allbinary.business.init', class).

jmethod('JcWeblisketFinder', s, jclinit, [],
    [nop,
        set(sf('JcWeblisketFinder', 'instance'), new('JcWeblisketFinder', [])),
        set(sf('JcWeblisketFinder', 'KEY'), "installerdata.dat")]).

    
jmethod('JcWeblisketFinder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWeblisketFinder', 'instance'))]).

    
jmethod('JcWeblisketFinder', s, jnew, [],
    [ret(alloc('JcWeblisketFinder', jinit_JcWeblisketFinder, [], false))]).

jmethod('JcWeblisketFinder', i, jinit_JcWeblisketFinder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_subDirectory), scall('JcSubDirectory', jm_getInstance, []))]).

    
jmethod('JcWeblisketFinder', i, jm_findAll, [l_path],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "findAll"])),
            ret(send(fld(this, f_subDirectory), jm_search, [sf('JcWeblisketFinder', 'KEY'), scall('JcAbFile', jm_createAbFile, [l_path])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "findAll", l_e])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "findAll", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcWeblisketFinder', i, jm_getInstallationPath, [l_file],
    [nop,
        try([
            local(l_filePath, send(l_file, jm_getPath, [])),
            local(l_end, send(l_filePath, jm_indexOf, [sf('JcWeblisketFinder', 'KEY')])),
            if(cmp(lt, l_end, 0), [
                ret(null)], []),
            ret(send(l_filePath, jm_substring, [0, l_end]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstallationPath", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcWeblisketFinder', s, jm_main, [l_args],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_vector, send(scall('JcWeblisketFinder', jm_getInstance, []), jm_findAll, [fld(l_stringUtil, f_EMPTY_STRING)])),
        do(rt(println, [str(send(l_vector, jm_size, []))]))]).

