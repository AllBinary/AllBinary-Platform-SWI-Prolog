% Generated Code Do Not Modify

jclass('JcFrictionProperties', 'JObject', [], [], [], 'org.allbinary.game.physics', class).

jmethod('JcFrictionProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcFrictionProperties', s, jnew, [],
    [ret(alloc('JcFrictionProperties', jinit_JcFrictionProperties, [], false))]).

jmethod('JcFrictionProperties', i, jinit_JcFrictionProperties, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFrictionProperties', i, jm_friction, [l_velocityProperties, l_nominator],
    [nop,
        do(send(sf('JcDragVelocityBehavior', 'instance'), jm_reduce, [l_velocityProperties, l_nominator, scall('JcFrictionData', jm_getFrictionDenominator, [])]))]).

