% Generated Code Do Not Modify

jclass('JcDropWeaponSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.ag.weapon.media.audio', class).

jmethod('JcDropWeaponSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcDropWeaponSound', 'soundInterface'), new('JcDropWeaponSound', []))]).

    
jmethod('JcDropWeaponSound', s, jnew, [],
    [ret(alloc('JcDropWeaponSound', jinit_JcDropWeaponSound, [], false))]).

jmethod('JcDropWeaponSound', i, jinit_JcDropWeaponSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/mine.wav"]))]).

    
jmethod('JcDropWeaponSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDropWeaponSound', 'soundInterface'))]).

