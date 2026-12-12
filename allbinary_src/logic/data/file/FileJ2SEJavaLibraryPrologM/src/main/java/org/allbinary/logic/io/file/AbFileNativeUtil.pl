% Generated Code Do Not Modify

jclass('JcAbFileNativeUtil', 'JObject', [], [], [], 'org.allbinary.logic.io.file', class).

jmethod('JcAbFileNativeUtil', s, jclinit, [],
    [nop]).

jmethod('JcAbFileNativeUtil', s, jnew, [],
    [ret(alloc('JcAbFileNativeUtil', jinit_JcAbFileNativeUtil, [], false))]).

jmethod('JcAbFileNativeUtil', i, jinit_JcAbFileNativeUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAbFileNativeUtil', s, jm_get, [l_file],
    [nop,
        ret(send(l_file, jm_getFile, []))]).

