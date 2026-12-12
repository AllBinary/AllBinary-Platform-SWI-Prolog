% Generated Code Do Not Modify

jclass('JcAbFileOutputStream', 'JcFileOutputStream', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcAbFileOutputStream', s, jclinit, [],
    [nop,
        do(scall('JcFileOutputStream', jclinit, []))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromAbFile, [l_file],
    [nop,
        ret(new('JcAbFileOutputStream', [send(l_file, jm_getPath, []), false]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromAbFileAppend, [l_file, l_append],
    [nop,
        ret(new('JcAbFileOutputStream', [send(l_file, jm_getPath, []), l_append]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromFilePath, [l_name],
    [nop,
        ret(new('JcAbFileOutputStream', [l_name, false]))]).

    
jmethod('JcAbFileOutputStream', s, jm_createFromFilePathAppend, [l_name, l_append],
    [nop,
        ret(new('JcAbFileOutputStream', [l_name, l_append]))]).

    
jmethod('JcAbFileOutputStream', s, jnew, [l_name, l_append],
    [ret(alloc('JcAbFileOutputStream', jinit_JcAbFileOutputStream, [l_name, l_append], false))]).

jmethod('JcAbFileOutputStream', i, jinit_JcAbFileOutputStream, [l_name, l_append],
    [nop,
        do(nv(this, 'JcFileOutputStream', jinit_JcFileOutputStream, [l_name, l_append]))]).

