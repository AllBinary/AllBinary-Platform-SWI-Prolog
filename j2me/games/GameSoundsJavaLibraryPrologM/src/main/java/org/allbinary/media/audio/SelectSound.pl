% Generated Code Do Not Modify

jclass('JcSelectSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcSelectSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcSelectSound', 'soundInterface'), new('JcSelectSound', []))]).

    
jmethod('JcSelectSound', s, jnew, [],
    [ret(alloc('JcSelectSound', jinit_JcSelectSound, [], false))]).

jmethod('JcSelectSound', i, jinit_JcSelectSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/select.wav"]))]).

    
jmethod('JcSelectSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSelectSound', 'soundInterface'))]).

