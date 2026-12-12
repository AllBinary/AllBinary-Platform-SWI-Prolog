% Generated Code Do Not Modify

jclass('JcGameYouWinSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcGameYouWinSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcGameYouWinSound', 'soundInterface'), new('JcGameYouWinSound', []))]).

    
jmethod('JcGameYouWinSound', s, jnew, [],
    [ret(alloc('JcGameYouWinSound', jinit_JcGameYouWinSound, [], false))]).

jmethod('JcGameYouWinSound', i, jinit_JcGameYouWinSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/youwin.wav"]))]).

    
jmethod('JcGameYouWinSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameYouWinSound', 'soundInterface'))]).

