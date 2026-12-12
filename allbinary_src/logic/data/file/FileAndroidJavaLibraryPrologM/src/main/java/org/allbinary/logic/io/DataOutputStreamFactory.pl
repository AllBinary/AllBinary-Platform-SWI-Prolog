% Generated Code Do Not Modify

jclass('JcDataOutputStreamFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcDataOutputStreamFactory', s, jclinit, [],
    [nop,
        set(sf('JcDataOutputStreamFactory', 'instance'), new('JcDataOutputStreamFactory', []))]).

jmethod('JcDataOutputStreamFactory', s, jnew, [],
    [ret(alloc('JcDataOutputStreamFactory', jinit_JcDataOutputStreamFactory, [], false))]).

jmethod('JcDataOutputStreamFactory', i, jinit_JcDataOutputStreamFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDataOutputStreamFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDataOutputStreamFactory', 'instance'))]).

    
jmethod('JcDataOutputStreamFactory', i, jm_getInstanceForAbFile, [l_file],
    [nop,
        local(l_idFileOutputStream, scall('JcAbFileOutputStream', jm_createFromAbFile, [l_file])),
        local(l_idOutData, new('JcAbDataOutputStream', [l_idFileOutputStream])),
        ret(l_idOutData)]).

    
jmethod('JcDataOutputStreamFactory', i, jm_getInstance, [l_filePath, l_fileName],
    [nop,
        local(l_fileStreamFactory, scall('JcFileStreamFactory', jm_getInstance, [])),
        local(l_fileOutputStream, send(l_fileStreamFactory, jm_getFileOutputStreamInstance, [l_filePath, l_fileName])),
        local(l_idOutData, new('JcAbDataOutputStream', [l_fileOutputStream])),
        ret(l_idOutData)]).

