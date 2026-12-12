% Generated Code Do Not Modify

jclass('JcPointsResources', 'JObject', [], [f_RESOURCE = null, f_RESOURCE_2 = null, f_RESOURCE_3 = null, f_RESOURCE_4 = null], ['SINGLETON' = null], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPointsResources', s, jclinit, [],
    [nop,
        set(sf('JcPointsResources', 'SINGLETON'), new('JcPointsResources', []))]).

    
jmethod('JcPointsResources', s, jnew, [],
    [ret(alloc('JcPointsResources', jinit_JcPointsResources, [], false))]).

jmethod('JcPointsResources', i, jinit_JcPointsResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE), "points_drop_20_by_20.png"),
        set(fld(this, f_RESOURCE_2), "points_2_drop_20_by_20.png"),
        set(fld(this, f_RESOURCE_3), "points_3_drop_20_by_20.png"),
        set(fld(this, f_RESOURCE_4), "points_4_drop_20_by_20.png")]).

    
jmethod('JcPointsResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPointsResources', 'SINGLETON'))]).

