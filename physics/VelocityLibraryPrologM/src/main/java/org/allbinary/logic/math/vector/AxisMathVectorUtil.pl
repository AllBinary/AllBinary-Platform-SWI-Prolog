% Generated Code Do Not Modify

jclass('JcAxisMathVectorUtil', 'JObject', [], [f_noDecimalTrigTable = null], ['instance' = null], 'org.allbinary.logic.math.vector', class).

jmethod('JcAxisMathVectorUtil', s, jclinit, [],
    [nop,
        set(sf('JcAxisMathVectorUtil', 'instance'), new('JcAxisMathVectorUtil', []))]).

jmethod('JcAxisMathVectorUtil', s, jnew, [],
    [ret(alloc('JcAxisMathVectorUtil', jinit_JcAxisMathVectorUtil, [], false))]).

jmethod('JcAxisMathVectorUtil', i, jinit_JcAxisMathVectorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_noDecimalTrigTable), scall('JcNoDecimalTrigTable', jm_getInstance, []))]).

    
jmethod('JcAxisMathVectorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAxisMathVectorUtil', 'instance'))]).

    
jmethod('JcAxisMathVectorUtil', i, jm_calculateX, [l_magnitude, l_angle],
    [nop,
        ret(bin(l, div, bin(l, mul, l_magnitude, send(fld(this, f_noDecimalTrigTable), jm_cos, [l_angle])), 10))]).

    
jmethod('JcAxisMathVectorUtil', i, jm_calculateY, [l_magnitude, l_angle],
    [nop,
        ret(bin(l, div, bin(l, mul, l_magnitude, send(fld(this, f_noDecimalTrigTable), jm_sin, [l_angle])), 10))]).

    
jmethod('JcAxisMathVectorUtil', i, jm_calculateZ, [l_magnitude, l_otherAngle],
    [nop,
        ret(bin(l, div, bin(l, mul, l_magnitude, send(fld(this, f_noDecimalTrigTable), jm_sin, [l_otherAngle])), 10))]).

