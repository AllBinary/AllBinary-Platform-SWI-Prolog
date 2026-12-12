% Generated Code Do Not Modify

jclass('JcPreLoadPlatformImage', 'JcPlatformImage', [], [], ['instance' = null], 'javax.microedition.lcdui', class).

jmethod('JcPreLoadPlatformImage', s, jclinit, [],
    [nop,
        do(scall('JcPlatformImage', jclinit, [])),
        set(sf('JcPreLoadPlatformImage', 'instance'), new('JcPreLoadPlatformImage', []))]).

jmethod('JcPreLoadPlatformImage', s, jnew, [],
    [ret(alloc('JcPreLoadPlatformImage', jinit_JcPreLoadPlatformImage, [], false))]).

jmethod('JcPreLoadPlatformImage', i, jinit_JcPreLoadPlatformImage, [],
    [do(nv(this, 'JcPlatformImage', jinit_JcPlatformImage, []))]).

    
jmethod('JcPreLoadPlatformImage', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPreLoadPlatformImage', 'instance'))]).

