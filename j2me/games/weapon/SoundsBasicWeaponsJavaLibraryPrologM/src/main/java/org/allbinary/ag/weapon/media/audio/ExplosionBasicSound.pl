% Generated Code Do Not Modify

jclass('JcExplosionBasicSound', 'JcCompositeSound', [], [], ['soundInterface' = null], 'org.allbinary.ag.weapon.media.audio', class).

jmethod('JcExplosionBasicSound', s, jclinit, [],
    [nop,
        do(scall('JcCompositeSound', jclinit, [])),
        set(sf('JcExplosionBasicSound', 'soundInterface'), new('JcExplosionBasicSound', []))]).

    
jmethod('JcExplosionBasicSound', s, jnew, [],
    [ret(alloc('JcExplosionBasicSound', jinit_JcExplosionBasicSound, [], false))]).

jmethod('JcExplosionBasicSound', i, jinit_JcExplosionBasicSound, [],
    [nop,
        do(nv(this, 'JcCompositeSound', jinit_JcCompositeSound, ["resource:/wav/explosion.wav"]))]).

    
jmethod('JcExplosionBasicSound', s, jm_getInstance, [],
    [nop,
        ret(sf('JcExplosionBasicSound', 'soundInterface'))]).

