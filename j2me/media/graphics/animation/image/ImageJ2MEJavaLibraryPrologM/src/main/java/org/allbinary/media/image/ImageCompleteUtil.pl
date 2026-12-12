% Generated Code Do Not Modify

jclass('JcImageCompleteUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCompleteUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCompleteUtil', 'instance'), new('JcImageCompleteUtil', []))]).

jmethod('JcImageCompleteUtil', s, jnew, [],
    [ret(alloc('JcImageCompleteUtil', jinit_JcImageCompleteUtil, [], false))]).

jmethod('JcImageCompleteUtil', i, jinit_JcImageCompleteUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageCompleteUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCompleteUtil', 'instance'))]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForImage, [l_image, l_name],
    [nop]).

