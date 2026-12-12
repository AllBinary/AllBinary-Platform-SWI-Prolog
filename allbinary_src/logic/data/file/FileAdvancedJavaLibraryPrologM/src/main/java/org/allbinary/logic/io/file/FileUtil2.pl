% Generated Code Do Not Modify

jclass('JcFileUtil2', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_streamUtil = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileUtil2', s, jclinit, [],
    [nop,
        set(sf('JcFileUtil2', 'instance'), new('JcFileUtil2', []))]).

    
jmethod('JcFileUtil2', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileUtil2', 'instance'))]).

    
jmethod('JcFileUtil2', s, jnew, [],
    [ret(alloc('JcFileUtil2', jinit_JcFileUtil2, [], false))]).

jmethod('JcFileUtil2', i, jinit_JcFileUtil2, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_streamUtil), scall('JcStreamUtil', jm_getInstance, []))]).

    
jmethod('JcFileUtil2', i, jm_loadFileAsList, [l_file, l_max, l_byteArray1],
    [nop,
        local(l_inputStream, null),
        try([
            set(l_inputStream, scall('JcAbFileInputStream', jm_createFromAbFile, [l_file]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))])], none),
        ret(send(scall('JcSimpleFileUtil', jm_getInstance, []), jm_loadFileAsList, [l_inputStream, l_max, l_byteArray1]))]).

