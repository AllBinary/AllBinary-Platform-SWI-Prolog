% Generated Code Do Not Modify

jclass('JcPointsUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcPointsUtil', s, jclinit, [],
    [nop,
        set(sf('JcPointsUtil', 'instance'), new('JcPointsUtil', []))]).

jmethod('JcPointsUtil', s, jnew, [],
    [ret(alloc('JcPointsUtil', jinit_JcPointsUtil, [], false))]).

jmethod('JcPointsUtil', i, jinit_JcPointsUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPointsUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPointsUtil', 'instance'))]).

    
jmethod('JcPointsUtil', i, jm_doTransforms, [l_pointVector, l_angle, l_fulcrumPoint],
    [nop,
        ret(send(scall('JcVectorRotationGenerator', jm_getInstance, []), jm_getListAtAngle, [send(l_fulcrumPoint, jm_getX, []), send(l_fulcrumPoint, jm_getY, []), l_pointVector, send(scall('JcAngleFactory', jm_getInstance, []), jm_getAt, [send(l_angle, jm_intValue, [])])]))]).

