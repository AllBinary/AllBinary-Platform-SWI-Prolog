% Generated Code Do Not Modify

jclass('JcAbFileLocalInputStream', 'JcAbFileInputStream', [], [], [], 'org.allbinary.logic.io', class).

jmethod('JcAbFileLocalInputStream', s, jclinit, [],
    [nop,
        do(scall('JcAbFileInputStream', jclinit, []))]).

    
jmethod('JcAbFileLocalInputStream', s, jnew, [l_file],
    [ret(alloc('JcAbFileLocalInputStream', jinit_JcAbFileLocalInputStream, [l_file], false))]).

jmethod('JcAbFileLocalInputStream', i, jinit_JcAbFileLocalInputStream, [l_file],
    [nop,
        do(nv(this, 'JcAbFileInputStream', jinit_JcAbFileInputStream, [send(scall('JcAbFileNativeUtil', jm_get, [l_file]), jm_getPath, [])]))]).

