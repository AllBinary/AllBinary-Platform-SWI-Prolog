% Generated Code Do Not Modify

jclass('JcLayerDistanceUtil', 'JObject', [], [f_mathUtil = null], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcLayerDistanceUtil', s, jclinit, [],
    [nop,
        set(sf('JcLayerDistanceUtil', 'instance'), new('JcLayerDistanceUtil', []))]).

jmethod('JcLayerDistanceUtil', s, jnew, [],
    [ret(alloc('JcLayerDistanceUtil', jinit_JcLayerDistanceUtil, [], false))]).

jmethod('JcLayerDistanceUtil', i, jinit_JcLayerDistanceUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, []))]).

    
jmethod('JcLayerDistanceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerDistanceUtil', 'instance'))]).

    
jmethod('JcLayerDistanceUtil', i, jm_getDistance, [l_layerInterface, l_layerInterface2],
    [nop,
        local(l_dx, bin(i, sub, bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getHalfWidth, [])), bin(i, add, send(l_layerInterface2, jm_getXP, []), send(l_layerInterface2, jm_getHalfWidth, [])))),
        local(l_dy, bin(i, sub, bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHalfHeight, [])), bin(i, add, send(l_layerInterface2, jm_getYP, []), send(l_layerInterface2, jm_getHalfHeight, [])))),
        ret(send(fld(this, f_mathUtil), jm_sqrt, [bin(i, add, bin(i, mul, l_dx, l_dx), bin(i, mul, l_dy, l_dy))]))]).

    
jmethod('JcLayerDistanceUtil', i, jm_getDistance3D, [l_layerInterface, l_layerInterface2],
    [nop,
        local(l_dx, bin(i, sub, bin(i, add, send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getHalfWidth, [])), bin(i, add, send(l_layerInterface2, jm_getXP, []), send(l_layerInterface2, jm_getHalfWidth, [])))),
        local(l_dy, bin(i, sub, bin(i, add, send(l_layerInterface, jm_getYP, []), send(l_layerInterface, jm_getHalfHeight, [])), bin(i, add, send(l_layerInterface2, jm_getYP, []), send(l_layerInterface2, jm_getHalfHeight, [])))),
        local(l_dz, bin(i, sub, bin(i, add, send(l_layerInterface, jm_getZP, []), send(l_layerInterface, jm_getHalfDepth, [])), bin(i, add, send(l_layerInterface2, jm_getZP, []), send(l_layerInterface2, jm_getHalfDepth, [])))),
        ret(send(fld(this, f_mathUtil), jm_sqrt, [bin(i, add, bin(i, add, bin(i, mul, l_dx, l_dx), bin(i, mul, l_dy, l_dy)), bin(i, mul, l_dz, l_dz))]))]).

    
jmethod('JcLayerDistanceUtil', i, jm_getDistanceAt, [l_layerInterface, l_point],
    [nop,
        local(l_dx, bin(i, sub, send(l_layerInterface, jm_getXP, []), send(l_point, jm_getX, []))),
        local(l_dy, bin(i, sub, send(l_layerInterface, jm_getYP, []), send(l_point, jm_getY, []))),
        ret(send(fld(this, f_mathUtil), jm_sqrt, [bin(i, add, bin(i, mul, l_dx, l_dx), bin(i, mul, l_dy, l_dy))]))]).

