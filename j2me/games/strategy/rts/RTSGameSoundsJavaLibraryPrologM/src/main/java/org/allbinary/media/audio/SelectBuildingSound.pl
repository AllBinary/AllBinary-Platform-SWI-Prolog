% Generated Code Do Not Modify

jclass('JcSelectBuildingSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcSelectBuildingSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcSelectBuildingSound', 'soundInterface'), new('JcSelectBuildingSound', []))]).

    
jmethod('JcSelectBuildingSound', s, jnew, [],
    [ret(alloc('JcSelectBuildingSound', jinit_JcSelectBuildingSound, [], false))]).

jmethod('JcSelectBuildingSound', i, jinit_JcSelectBuildingSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/select_building.wav"]))]).

    
jmethod('JcSelectBuildingSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSelectBuildingSound', 'soundInterface'))]).

