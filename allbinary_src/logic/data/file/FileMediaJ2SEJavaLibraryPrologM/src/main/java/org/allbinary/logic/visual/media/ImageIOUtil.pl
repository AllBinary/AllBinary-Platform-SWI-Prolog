% Generated Code Do Not Modify

jclass('JcImageIOUtil', 'JObject', [], [], [], 'org.allbinary.logic.visual.media', class).

jmethod('JcImageIOUtil', s, jclinit, [],
    [nop]).

jmethod('JcImageIOUtil', s, jnew, [],
    [ret(alloc('JcImageIOUtil', jinit_JcImageIOUtil, [], false))]).

jmethod('JcImageIOUtil', i, jinit_JcImageIOUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageIOUtil', s, jm_read, [l_file],
    [nop,
        ret(scall('JcImageIO', jm_read, [scall('JcAbFileNativeUtil', jm_get, [l_file])]))]).

    
jmethod('JcImageIOUtil', s, jm_write, [l_renderedImage, l_name, l_file],
    [nop,
        ret(scall('JcImageIO', jm_write, [l_renderedImage, l_name, scall('JcAbFileNativeUtil', jm_get, [l_file])]))]).

