% Generated Code Do Not Modify

jclass('JcFilePathUtil', 'JObject', [], [], [], 'org.allbinary.logic.io.file', class).

jmethod('JcFilePathUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcFilePathUtil', s, jnew, [],
    [ret(alloc('JcFilePathUtil', jinit_JcFilePathUtil, [], false))]).

jmethod('JcFilePathUtil', i, jinit_JcFilePathUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFilePathUtil', s, jm_adjust, [l_path],
    [nop,
        local(l_abPathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_filePathData, scall('JcFilePathData', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_path]), [
            ret(fld(l_filePathData, f_PATH_START))], []),
        set(l_path, sendh(l_path, jm_replace, [fld(l_abPathData, f_SEPARATORCHAR), fld(l_filePathData, f_SEPARATORCHAR)], ['C', 'C'])),
        ret(l_path)]).

