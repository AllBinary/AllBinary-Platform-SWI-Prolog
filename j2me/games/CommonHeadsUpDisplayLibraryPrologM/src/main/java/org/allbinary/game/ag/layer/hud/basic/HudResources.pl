% Generated Code Do Not Modify

jclass('JcHudResources', 'JObject', [], [f_RESOURCE_LIFE = null, f_RESOURCE_HEALTH = null], ['instance' = null], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcHudResources', s, jclinit, [],
    [nop,
        set(sf('JcHudResources', 'instance'), new('JcHudResources', []))]).

    
jmethod('JcHudResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHudResources', 'instance'))]).

    
jmethod('JcHudResources', s, jnew, [],
    [ret(alloc('JcHudResources', jinit_JcHudResources, [], false))]).

jmethod('JcHudResources', i, jinit_JcHudResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE_LIFE), "/hud_life_10_by_10.png"),
        set(fld(this, f_RESOURCE_HEALTH), "/hud_health_10_by_10.png")]).

