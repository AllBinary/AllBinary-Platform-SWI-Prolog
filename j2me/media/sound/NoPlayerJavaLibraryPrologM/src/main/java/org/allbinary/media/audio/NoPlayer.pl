% Generated Code Do Not Modify

jclass('JcNoPlayer', 'JcBasicPlayer', [], [], ['NO_PLAYER' = null], 'org.allbinary.media.audio', class).

jmethod('JcNoPlayer', s, jclinit, [],
    [nop,
        do(scall('JcBasicPlayer', jclinit, [])),
        set(sf('JcNoPlayer', 'NO_PLAYER'), new('JcNoPlayer', []))]).

    
jmethod('JcNoPlayer', s, jnew, [],
    [ret(alloc('JcNoPlayer', jinit_JcNoPlayer, [], false))]).

jmethod('JcNoPlayer', i, jinit_JcNoPlayer, [],
    [nop,
        do(nv(this, 'JcBasicPlayer', jinit_JcBasicPlayer, []))]).

    
jmethod('JcNoPlayer', i, jm_close, [],
    [nop]).

    
jmethod('JcNoPlayer', i, jm_getContentType, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING))]).

    
jmethod('JcNoPlayer', i, jm_getControl, [l_controlType],
    [nop,
        ret(new('JcNullControl', []))]).

    
jmethod('JcNoPlayer', i, jm_getControls, [],
    [nop,
        ret(newarr([0], null))]).

