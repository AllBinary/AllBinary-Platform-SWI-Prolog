% Generated Code Do Not Modify

jclass('JcAbFileInputStream', 'JcFileInputStream', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcAbFileInputStream', s, jclinit, [],
    [nop,
        do(scall('JcFileInputStream', jclinit, []))]).

    
jmethod('JcAbFileInputStream', s, jnew, [l_name],
    [ret(alloc('JcAbFileInputStream', jinit_JcAbFileInputStream, [l_name], false))]).

jmethod('JcAbFileInputStream', i, jinit_JcAbFileInputStream, [l_name],
    [nop,
        do(nv(this, 'JcFileInputStream', jinit_JcFileInputStream, [l_name]))]).

    
jmethod('JcAbFileInputStream', s, jm_createFromAbFile, [l_file],
    [nop,
        ret(new('JcAbFileInputStream', [send(scall('JcAbFileNativeUtil', jm_get, [l_file]), jm_getPath, [])]))]).

    
jmethod('JcAbFileInputStream', s, jm_createFromFile, [l_file],
    [nop,
        ret(new('JcAbFileInputStream', [send(l_file, jm_getPath, [])]))]).

