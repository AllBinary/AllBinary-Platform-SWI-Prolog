% Generated Code Do Not Modify

jclass('JcErrorSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcErrorSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcErrorSound', 'soundInterface'), new('JcErrorSound', []))]).

    
jmethod('JcErrorSound', s, jnew, [],
    [ret(alloc('JcErrorSound', jinit_JcErrorSound, [], false))]).

jmethod('JcErrorSound', i, jinit_JcErrorSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/error.wav"]))]).

    
jmethod('JcErrorSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcErrorSound', 'soundInterface'))]).

