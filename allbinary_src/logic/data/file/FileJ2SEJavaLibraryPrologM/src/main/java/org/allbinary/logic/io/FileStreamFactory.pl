% Generated Code Do Not Modify

jclass('JcFileStreamFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.logic.io', class).

jmethod('JcFileStreamFactory', s, jclinit, [],
    [nop,
        set(sf('JcFileStreamFactory', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcFileStreamFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcFileStreamFactory', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcFileStreamFactory', 'SINGLETON'), new('JcFileStreamFactory', []))], []),
        ret(sf('JcFileStreamFactory', 'SINGLETON'))]).

    
jmethod('JcFileStreamFactory', s, jnew, [],
    [ret(alloc('JcFileStreamFactory', jinit_JcFileStreamFactory, [], false))]).

jmethod('JcFileStreamFactory', i, jinit_JcFileStreamFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFileStreamFactory', i, jm_getFileInputStreamInstance, [l_path, l_fileName],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [l_path, l_fileName])),
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
        ret(scall('JcAbFileInputStream', jm_createFromAbFile, [l_file]))]).

    
jmethod('JcFileStreamFactory', i, jm_getFileOutputStreamInstance, [l_path, l_fileName],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [l_path, l_fileName])),
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
        if(send(l_file, jm_exists, []), [
            do(send(l_file, jm_delete, [])),
            do(send(l_file, jm_createNewFile, []))], []),
        ret(scall('JcAbFileOutputStream', jm_createFromAbFile, [l_file]))]).

    
jmethod('JcFileStreamFactory', i, jm_delete, [l_path, l_fileName],
    [nop,
        local(l_FILEABPATH, new('JcAbPath', [l_path, l_fileName])),
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_FILEABPATH])),
        do(send(l_file, jm_delete, []))]).

