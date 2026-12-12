% Generated Code Do Not Modify

jclass('JcFileFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFileFactory', s, jclinit, [],
    [nop,
        set(sf('JcFileFactory', 'instance'), new('JcFileFactory', []))]).

jmethod('JcFileFactory', s, jnew, [],
    [ret(alloc('JcFileFactory', jinit_JcFileFactory, [], false))]).

jmethod('JcFileFactory', i, jinit_JcFileFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFileFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileFactory', 'instance'))]).

    
jmethod('JcFileFactory', i, jm_getInstance, [l_filePath],
    [nop,
        ret(scall('JcAbFile', jm_createAbFileFromRawPath, [l_filePath]))]).

    
jmethod('JcFileFactory', i, jm_getInstance, [l_file, l_childFilePath],
    [nop,
        ret(scall('JcAbFile', jm_createAbFileWithChild, [l_file, l_childFilePath]))]).

    
jmethod('JcFileFactory', i, jm_isFile, [l_path],
    [nop,
        local(l_file, scall('JcAbFile', jm_createAbFile, [l_path])),
        if(send(l_file, jm_exists, []), [
            ret(true)], [
            ret(false)])]).

