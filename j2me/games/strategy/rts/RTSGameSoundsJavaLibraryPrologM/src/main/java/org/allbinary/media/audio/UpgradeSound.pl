% Generated Code Do Not Modify

jclass('JcUpgradeSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcUpgradeSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcUpgradeSound', 'soundInterface'), new('JcUpgradeSound', []))]).

    
jmethod('JcUpgradeSound', s, jnew, [],
    [ret(alloc('JcUpgradeSound', jinit_JcUpgradeSound, [], false))]).

jmethod('JcUpgradeSound', i, jinit_JcUpgradeSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/upgrade.wav"]))]).

    
jmethod('JcUpgradeSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUpgradeSound', 'soundInterface'))]).

