% Generated Code Do Not Modify

jclass('JcPostLoadPlatformImage', 'JcPlatformImage', [], [], ['instance' = null], 'javax.microedition.lcdui', class).

jmethod('JcPostLoadPlatformImage', s, jclinit, [],
    [nop,
        do(scall('JcPlatformImage', jclinit, [])),
        set(sf('JcPostLoadPlatformImage', 'instance'), new('JcPostLoadPlatformImage', []))]).

jmethod('JcPostLoadPlatformImage', s, jnew, [],
    [ret(alloc('JcPostLoadPlatformImage', jinit_JcPostLoadPlatformImage, [], false))]).

jmethod('JcPostLoadPlatformImage', i, jinit_JcPostLoadPlatformImage, [],
    [do(nv(this, 'JcPlatformImage', jinit_JcPlatformImage, []))]).

    
jmethod('JcPostLoadPlatformImage', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPostLoadPlatformImage', 'instance'))]).

