% Generated Code Do Not Modify

jclass('JcNullTickable', 'JObject', ['JcTickableInterface'], [f_NAME = null], ['SINGLETON' = null], 'org.allbinary.game.tick', class).

jmethod('JcNullTickable', s, jclinit, [],
    [nop,
        set(sf('JcNullTickable', 'SINGLETON'), new('JcNullTickable', []))]).

jmethod('JcNullTickable', s, jnew, [],
    [ret(alloc('JcNullTickable', jinit_JcNullTickable, [], false))]).

jmethod('JcNullTickable', i, jinit_JcNullTickable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "NulLTickable")]).

    
jmethod('JcNullTickable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullTickable', 'SINGLETON'))]).

    
jmethod('JcNullTickable', i, jm_processTick, [l_allBinaryLayerManager],
    [nop]).

    
jmethod('JcNullTickable', i, jm_getName, [],
    [nop,
        ret(fld(this, f_NAME))]).

