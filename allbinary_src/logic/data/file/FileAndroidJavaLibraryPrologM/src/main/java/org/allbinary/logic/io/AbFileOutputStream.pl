% Generated Code Do Not Modify

jclass('JcAbFileOutputStream', 'JcOutputStream', [], [f_fileOutputStream = null], [], 'org.allbinary.logic.io', class).

jmethod('JcAbFileOutputStream', s, jclinit, [],
    [nop,
        do(scall('JcOutputStream', jclinit, []))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromAbFile, [l_file],
    [nop,
        ret(new('JcAbFileOutputStream', [new('JcFileOutputStream', [scall('JcAbFileNativeUtil', jm_get, [l_file])])]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromAbFileAppend, [l_file, l_append],
    [nop,
        ret(new('JcAbFileOutputStream', [new('JcFileOutputStream', [send(l_file, jm_getPath, [])])]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromFilePath, [l_name],
    [nop,
        ret(new('JcAbFileOutputStream', [new('JcFileOutputStream', [l_name])]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromFilePathAppend, [l_name, l_append],
    [nop,
        ret(new('JcAbFileOutputStream', [new('JcFileOutputStream', [l_name])]))]).

    
jmethod('JcAbFileOutputStream', s, jnew, [l_fileOutputStream],
    [ret(alloc('JcAbFileOutputStream', jinit_JcAbFileOutputStream, [l_fileOutputStream], false))]).

jmethod('JcAbFileOutputStream', i, jinit_JcAbFileOutputStream, [l_fileOutputStream],
    [nop,
        do(nv(this, 'JcOutputStream', jinit_JcOutputStream, [])),
        set(fld(this, f_fileOutputStream), l_fileOutputStream)]).

    
jmethod('JcAbFileOutputStream', i, jm_close, [],
    [nop,
        do(send(fld(this, f_fileOutputStream), jm_close, []))]).

    
jmethod('JcAbFileOutputStream', i, jm_getChannel, [],
    [nop,
        ret(send(fld(this, f_fileOutputStream), jm_getChannel, []))]).

    
jmethod('JcAbFileOutputStream', i, jm_write, [l_buffer],
    [ret(overload(this, [jm_write__1, jm_write__2], [['['], ['I']], [l_buffer]))]).

jmethod('JcAbFileOutputStream', i, jm_write__1, [l_buffer],
    [nop,
        do(send(fld(this, f_fileOutputStream), jm_write, [l_buffer]))]).

    
jmethod('JcAbFileOutputStream', i, jm_write, [l_buffer, l_offset, l_count],
    [nop,
        do(send(fld(this, f_fileOutputStream), jm_write, [l_buffer, l_offset, l_count]))]).

    
jmethod('JcAbFileOutputStream', i, jm_write__2, [l_b],
    [nop,
        do(send(fld(this, f_fileOutputStream), jm_write, [l_b]))]).

