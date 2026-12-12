% Generated Code Do Not Modify

jclass('JcGameBeginSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcGameBeginSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcGameBeginSound', 'soundInterface'), new('JcGameBeginSound', []))]).

    
jmethod('JcGameBeginSound', s, jnew, [],
    [ret(alloc('JcGameBeginSound', jinit_JcGameBeginSound, [], false))]).

jmethod('JcGameBeginSound', i, jinit_JcGameBeginSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/begin.wav"]))]).

    
jmethod('JcGameBeginSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameBeginSound', 'soundInterface'))]).

