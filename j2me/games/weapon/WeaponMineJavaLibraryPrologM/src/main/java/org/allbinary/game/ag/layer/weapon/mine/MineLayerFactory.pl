% Generated Code Do Not Modify

jclass('JcMineLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [f_viewPositionFactoryInterface = null], [], 'org.allbinary.game.ag.layer.weapon.mine', class).

jmethod('JcMineLayerFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcMineLayerFactory', s, jnew, [l_viewPositionFactoryInterface],
    [ret(alloc('JcMineLayerFactory', jinit_JcMineLayerFactory, [l_viewPositionFactoryInterface], false))]).

jmethod('JcMineLayerFactory', i, jinit_JcMineLayerFactory, [l_viewPositionFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_viewPositionFactoryInterface), l_viewPositionFactoryInterface)]).

    
jmethod('JcMineLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcMineLayer', [send(fld(this, f_viewPositionFactoryInterface), jm_getInstance, [])]))]).

