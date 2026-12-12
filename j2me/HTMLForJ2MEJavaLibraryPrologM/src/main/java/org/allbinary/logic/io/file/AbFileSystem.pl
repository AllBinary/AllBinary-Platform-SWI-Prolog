% Generated Code Do Not Modify

jclass('JcAbFileSystem', 'JObject', [], [f_logUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcAbFileSystem', s, jclinit, [],
    [nop,
        set(sf('JcAbFileSystem', 'instance'), new('JcAbFileSystem', []))]).

jmethod('JcAbFileSystem', s, jnew, [],
    [ret(alloc('JcAbFileSystem', jinit_JcAbFileSystem, [], false))]).

jmethod('JcAbFileSystem', i, jinit_JcAbFileSystem, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcAbFileSystem', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbFileSystem', 'instance'))]).

    
jmethod('JcAbFileSystem', i, jm_isDirectoryOrFile, [l_path],
    [nop,
        ret(false)]).

    
jmethod('JcAbFileSystem', i, jm_isDirectory, [l_path],
    [nop,
        ret(false)]).

    
jmethod('JcAbFileSystem', i, jm_getFilesAsStringArrayForPath, [l_currentDirPath],
    [nop,
        ret(send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []))]).

    
jmethod('JcAbFileSystem', i, jm_readAsString, [l_fileName],
    [nop,
        local(l_bytes, newarr([1000000], 0)),
        ret(send(this, jm_readAsString, [l_fileName, l_bytes]))]).

    
jmethod('JcAbFileSystem', i, jm_readAsString, [l_fileName, l_bytes],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAbFileSystem', i, jm_close, [l_closeable],
    [nop,
        try([
            if(ne(l_closeable, null), [
                local(l_inputStream, l_closeable),
                do(send(l_inputStream, jm_close, []))], []),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CLOSE), l_e])),
            ret(false)])], none)]).

