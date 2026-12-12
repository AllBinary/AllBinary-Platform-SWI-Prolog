% Generated Code Do Not Modify

jclass('JcFireworksSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcFireworksSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcFireworksSound', 'soundInterface'), new('JcFireworksSound', []))]).

    
jmethod('JcFireworksSound', s, jnew, [],
    [ret(alloc('JcFireworksSound', jinit_JcFireworksSound, [], false))]).

jmethod('JcFireworksSound', i, jinit_JcFireworksSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/fireworks.wav"]))]).

    
jmethod('JcFireworksSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFireworksSound', 'soundInterface'))]).

