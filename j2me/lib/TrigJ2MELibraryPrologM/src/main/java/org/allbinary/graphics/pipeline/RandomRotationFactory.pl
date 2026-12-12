% Generated Code Do Not Modify

jclass('JcRandomRotationFactory', 'JObject', [], [f_myRandomFactory = null, f_angleFactory = null], ['instance' = null], 'org.allbinary.graphics.pipeline', class).

jmethod('JcRandomRotationFactory', s, jclinit, [],
    [nop,
        set(sf('JcRandomRotationFactory', 'instance'), new('JcRandomRotationFactory', []))]).

jmethod('JcRandomRotationFactory', s, jnew, [],
    [ret(alloc('JcRandomRotationFactory', jinit_JcRandomRotationFactory, [], false))]).

jmethod('JcRandomRotationFactory', i, jinit_JcRandomRotationFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_angleFactory), scall('JcAngleFactory', jm_getInstance, []))]).

    
jmethod('JcRandomRotationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRandomRotationFactory', 'instance'))]).

    
jmethod('JcRandomRotationFactory', i, jm_getInstanceList, [l_vector, l_howMuch],
    [nop,
        local(l_graphicsPipe, new('JcBasicGraphicsPipeline', [l_vector])),
        do(send(l_graphicsPipe, jm_createMatrix, [])),
        do(send(l_graphicsPipe, jm_rotateToAngle, [send(fld(this, f_angleFactory), jm_getAt, [send(this, jm_getNextRandomAngle, [l_howMuch])])])),
        ret(send(l_graphicsPipe, jm_getMatrix, []))]).

    
jmethod('JcRandomRotationFactory', i, jm_getNextRandomAngle, [l_howMuch],
    [nop,
        ret(send(fld(this, f_myRandomFactory), jm_getNextInt, [bin(i, mul, l_howMuch, 10)]))]).

