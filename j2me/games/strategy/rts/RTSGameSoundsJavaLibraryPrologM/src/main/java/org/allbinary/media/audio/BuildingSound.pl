% Generated Code Do Not Modify

jclass('JcBuildingSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcBuildingSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcBuildingSound', 'soundInterface'), new('JcBuildingSound', []))]).

    
jmethod('JcBuildingSound', s, jnew, [],
    [ret(alloc('JcBuildingSound', jinit_JcBuildingSound, [], false))]).

jmethod('JcBuildingSound', i, jinit_JcBuildingSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/building.wav"]))]).

    
jmethod('JcBuildingSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBuildingSound', 'soundInterface'))]).

