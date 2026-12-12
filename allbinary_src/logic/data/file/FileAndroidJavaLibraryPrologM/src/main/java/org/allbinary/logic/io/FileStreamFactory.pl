% Generated Code Do Not Modify

jclass('JcFileStreamFactory', 'JObject', [], [f_context = null], ['SINGLETON' = null], 'org.allbinary.logic.io', class).

jmethod('JcFileStreamFactory', s, jclinit, [],
    [nop,
        set(sf('JcFileStreamFactory', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcFileStreamFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcFileStreamFactory', 'SINGLETON'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcFileStreamFactory', 'SINGLETON'), new('JcFileStreamFactory', [send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, [])]))], []),
        ret(sf('JcFileStreamFactory', 'SINGLETON'))]).

    
jmethod('JcFileStreamFactory', s, jnew, [l_context],
    [ret(alloc('JcFileStreamFactory', jinit_JcFileStreamFactory, [l_context], false))]).

jmethod('JcFileStreamFactory', i, jinit_JcFileStreamFactory, [l_context],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_context), l_context)]).

    
jmethod('JcFileStreamFactory', i, jm_getFileInputStreamInstance, [l_path, l_fileName],
    [nop,
        ret(new('JcAbFileInputStream', [send(send(this, jm_getContext, []), jm_openFileInput, [l_fileName])]))]).

    
jmethod('JcFileStreamFactory', i, jm_getFileOutputStreamInstance, [l_path, l_fileName],
    [nop,
        local(l_context, send(this, jm_getContext, [])),
        do(send(l_context, jm_deleteFile, [l_fileName])),
        ret(new('JcAbFileOutputStream', [send(l_context, jm_openFileOutput, [l_fileName, 0])]))]).

    
jmethod('JcFileStreamFactory', i, jm_delete, [l_path, l_fileName],
    [nop,
        do(send(send(this, jm_getContext, []), jm_deleteFile, [l_fileName]))]).

    
jmethod('JcFileStreamFactory', i, jm_getContext, [],
    [nop,
        ret(fld(this, f_context))]).

