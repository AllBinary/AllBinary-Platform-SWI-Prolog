% Generated Code Do Not Modify

jclass('JcDowngradeSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcDowngradeSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcDowngradeSound', 'soundInterface'), new('JcDowngradeSound', []))]).

    
jmethod('JcDowngradeSound', s, jnew, [],
    [ret(alloc('JcDowngradeSound', jinit_JcDowngradeSound, [], false))]).

jmethod('JcDowngradeSound', i, jinit_JcDowngradeSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/downgrade.wav"]))]).

    
jmethod('JcDowngradeSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDowngradeSound', 'soundInterface'))]).

