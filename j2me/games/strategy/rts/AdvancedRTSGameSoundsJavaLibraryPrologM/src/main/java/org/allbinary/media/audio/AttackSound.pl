% Generated Code Do Not Modify

jclass('JcAttackSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.media.audio', class).

jmethod('JcAttackSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcAttackSound', 'soundInterface'), new('JcAttackSound', []))]).

    
jmethod('JcAttackSound', s, jnew, [],
    [ret(alloc('JcAttackSound', jinit_JcAttackSound, [], false))]).

jmethod('JcAttackSound', i, jinit_JcAttackSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/attack.wav"]))]).

    
jmethod('JcAttackSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAttackSound', 'soundInterface'))]).

