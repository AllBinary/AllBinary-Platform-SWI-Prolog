% Generated Code Do Not Modify

jclass('JcFileFactory', 'JObject', [], [f_context = null], ['SINGLETON' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileFactory', s, jclinit, [],
    [nop,
        set(sf('JcFileFactory', 'SINGLETON'), new('JcFileFactory', [send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, [])]))]).

    
jmethod('JcFileFactory', s, jnew, [l_context],
    [ret(alloc('JcFileFactory', jinit_JcFileFactory, [l_context], false))]).

jmethod('JcFileFactory', i, jinit_JcFileFactory, [l_context],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_context), l_context)]).

    
jmethod('JcFileFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileFactory', 'SINGLETON'))]).

    
jmethod('JcFileFactory', i, jm_isFile, [l_path],
    [nop,
        try([
            do(send(fld(this, f_context), jm_openFileInput, [l_path])),
            ret(true)], [c(['JcFileNotFoundException'], l_e, [
            ret(false)])], none)]).

    
jmethod('JcFileFactory', i, jm_getContext, [],
    [nop,
        ret(fld(this, f_context))]).

    
jmethod('JcFileFactory', i, jm_getFile, [l_filePath],
    [nop,
        ret(scall('JcAbFile', jm_createAbFileFromRawPath, [l_filePath]))]).

    
jmethod('JcFileFactory', i, jm_getInstance, [l_file, l_childFilePath],
    [nop,
        ret(scall('JcAbFile', jm_createAbFileWithChild, [l_file, l_childFilePath]))]).

