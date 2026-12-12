% Generated Code Do Not Modify

jclass('JcHealthResources', 'JObject', [], [f_RESOURCE = null], ['SINGLETON' = null], 'org.allbinary.game.ag.layer.pickup.health', class).

jmethod('JcHealthResources', s, jclinit, [],
    [nop,
        set(sf('JcHealthResources', 'SINGLETON'), new('JcHealthResources', []))]).

    
jmethod('JcHealthResources', s, jnew, [],
    [ret(alloc('JcHealthResources', jinit_JcHealthResources, [], false))]).

jmethod('JcHealthResources', i, jinit_JcHealthResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE), "health_drop_20_by_20.png")]).

    
jmethod('JcHealthResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHealthResources', 'SINGLETON'))]).

