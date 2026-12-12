% Generated Code Do Not Modify

jclass('JcPointsLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [f_points = 0], [], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPointsLayerFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPointsLayerFactory', s, jnew, [l_points],
    [ret(alloc('JcPointsLayerFactory', jinit_JcPointsLayerFactory, [l_points], false))]).

jmethod('JcPointsLayerFactory', i, jinit_JcPointsLayerFactory, [l_points],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_points), l_points)]).

    
jmethod('JcPointsLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcPointsLayer', [fld(this, f_points)]))]).

