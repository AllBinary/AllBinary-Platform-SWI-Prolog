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
        local(l_file, new('JcFile', [l_path])),
        ret(or(send(l_file, jm_isDirectory, []), send(l_file, jm_isFile, [])))]).

    
jmethod('JcAbFileSystem', i, jm_isDirectory, [l_path],
    [nop,
        ret(send(new('JcFile', [l_path]), jm_isDirectory, []))]).

    
jmethod('JcAbFileSystem', i, jm_getFilesAsStringArrayForPath, [l_currentDirPath],
    [nop,
        local(l_file, new('JcFile', [l_currentDirPath])),
        if(send(l_file, jm_exists, []), [
            ret(send(l_file, jm_list, []))], [
            ret(send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []))])]).

    
jmethod('JcAbFileSystem', i, jm_readAsString, [l_fileName],
    [nop,
        local(l_bytes, newarr([1000000], 0)),
        ret(send(this, jm_readAsString, [l_fileName, l_bytes]))]).

    
jmethod('JcAbFileSystem', i, jm_readAsString, [l_fileName, l_bytes],
    [nop,
        local(l_closeable, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        try([
            local(l_idFile, new('JcFileInputStream', [l_fileName])),
            set(l_closeable, l_idFile),
            local(l_size, send(l_idFile, jm_read, [l_bytes])),
            if(cmp(gt, l_size, 0), [
                ret(rt(newString, [l_bytes, 0, l_size]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "readAsString", l_e]))])], [
            do(send(this, jm_close, [l_closeable]))]),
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

    
jmethod('JcAbFileSystem', s, jm_main, [l_args],
    [nop,
        local(l_isDirectory, send(scall('JcAbFileSystem', jm_getInstance, []), jm_isDirectory, ["c:"])),
        do(rt(println, [str(cat(str("isDirectory: "), str(l_isDirectory)))]))]).

