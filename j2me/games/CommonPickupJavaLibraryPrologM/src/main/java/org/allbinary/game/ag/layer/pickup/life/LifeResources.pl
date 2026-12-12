% Generated Code Do Not Modify

jclass('JcLifeResources', 'JObject', [], [f_RESOURCE = null], ['SINGLETON' = null], 'org.allbinary.game.ag.layer.pickup.life', class).

jmethod('JcLifeResources', s, jclinit, [],
    [nop,
        set(sf('JcLifeResources', 'SINGLETON'), new('JcLifeResources', []))]).

    
jmethod('JcLifeResources', s, jnew, [],
    [ret(alloc('JcLifeResources', jinit_JcLifeResources, [], false))]).

jmethod('JcLifeResources', i, jinit_JcLifeResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE), "life_drop_20_by_20.png")]).

    
jmethod('JcLifeResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLifeResources', 'SINGLETON'))]).

