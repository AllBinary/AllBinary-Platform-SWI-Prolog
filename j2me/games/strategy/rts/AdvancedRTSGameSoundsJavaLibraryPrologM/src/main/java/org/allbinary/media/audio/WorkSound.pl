% Generated Code Do Not Modify

jclass('JcWorkSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcWorkSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcWorkSound', 'soundInterface'), new('JcWorkSound', []))]).

    
jmethod('JcWorkSound', s, jnew, [],
    [ret(alloc('JcWorkSound', jinit_JcWorkSound, [], false))]).

jmethod('JcWorkSound', i, jinit_JcWorkSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/work.wav"]))]).

    
jmethod('JcWorkSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWorkSound', 'soundInterface'))]).

