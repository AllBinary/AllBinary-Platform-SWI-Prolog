% Generated Code Do Not Modify

jclass('JcGameYouLoseSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcGameYouLoseSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcGameYouLoseSound', 'soundInterface'), new('JcGameYouLoseSound', []))]).

    
jmethod('JcGameYouLoseSound', s, jnew, [],
    [ret(alloc('JcGameYouLoseSound', jinit_JcGameYouLoseSound, [], false))]).

jmethod('JcGameYouLoseSound', i, jinit_JcGameYouLoseSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/youlose.wav"]))]).

    
jmethod('JcGameYouLoseSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameYouLoseSound', 'soundInterface'))]).

