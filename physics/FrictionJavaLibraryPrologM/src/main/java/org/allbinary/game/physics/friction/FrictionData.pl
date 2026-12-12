% Generated Code Do Not Modify

jclass('JcFrictionData', 'JObject', [], [], ['FRICTION_DENOMINATOR' = 0], 'org.allbinary.game.physics.friction', class).

jmethod('JcFrictionData', s, jclinit, [],
    [nop,
        set(sf('JcFrictionData', 'FRICTION_DENOMINATOR'), 100)]).

    
jmethod('JcFrictionData', s, jnew, [],
    [ret(alloc('JcFrictionData', jinit_JcFrictionData, [], false))]).

jmethod('JcFrictionData', i, jinit_JcFrictionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFrictionData', s, jm_getFrictionDenominator, [],
    [nop,
        ret(sf('JcFrictionData', 'FRICTION_DENOMINATOR'))]).

