% Generated Code Do Not Modify

jclass('JcVisitorFileFilter', 'JObject', ['JcFileFilter'], [f_booleanVisitorInterface = null], [], 'org.allbinary.logic.io.file.filter', class).

jmethod('JcVisitorFileFilter', s, jclinit, [],
    [nop]).

    
jmethod('JcVisitorFileFilter', s, jnew, [l_booleanVisitorInterface],
    [ret(alloc('JcVisitorFileFilter', jinit_JcVisitorFileFilter, [l_booleanVisitorInterface], false))]).

jmethod('JcVisitorFileFilter', i, jinit_JcVisitorFileFilter, [l_booleanVisitorInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_booleanVisitorInterface), l_booleanVisitorInterface)]).

    
jmethod('JcVisitorFileFilter', i, jm_accept, [l_file],
    [ret(overload(this, [jm_accept__1, jm_accept__2], [['L:JcFile'], ['L:JcAbFile']], [l_file]))]).

jmethod('JcVisitorFileFilter', i, jm_accept__1, [l_file],
    [nop,
        local(l_abFile, scall('JcFileWrapperUtil', jm_wrapFile, [l_file])),
        local(l_isFileAcceptable, send(send(fld(this, f_booleanVisitorInterface), jm_visit, [l_abFile]), jm_booleanValue, [])),
        ret(or(l_isFileAcceptable, send(l_file, jm_isDirectory, [])))]).

    
jmethod('JcVisitorFileFilter', i, jm_accept__2, [l_file],
    [nop,
        local(l_isFileAcceptable, send(send(fld(this, f_booleanVisitorInterface), jm_visit, [l_file]), jm_booleanValue, [])),
        ret(or(l_isFileAcceptable, send(l_file, jm_isDirectory, [])))]).

