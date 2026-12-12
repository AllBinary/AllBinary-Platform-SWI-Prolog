% Generated Code Do Not Modify

jclass('JcFixedPoint', 'JObject', [], [f_ONE = 0], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcFixedPoint', s, jclinit, [],
    [nop,
        set(sf('JcFixedPoint', 'instance'), new('JcFixedPoint', []))]).

jmethod('JcFixedPoint', s, jnew, [],
    [ret(alloc('JcFixedPoint', jinit_JcFixedPoint, [], false))]).

jmethod('JcFixedPoint', i, jinit_JcFixedPoint, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ONE), bin(i, shl, 1, 16))]).

    
jmethod('JcFixedPoint', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFixedPoint', 'instance'))]).

    
jmethod('JcFixedPoint', i, jm_toFixed, [l_val],
    [ret(overload(this, [jm_toFixed__1, jm_toFixed__2], [['D'], ['F']], [l_val]))]).

jmethod('JcFixedPoint', i, jm_toFixed__1, [l_val],
    [nop,
        ret(conv(i, bin(d, mul, l_val, 65536.0)))]).

    
jmethod('JcFixedPoint', i, jm_toFixed__2, [l_val],
    [nop,
        ret(conv(i, bin(d, mul, l_val, 65536.0)))]).

    
jmethod('JcFixedPoint', i, jm_mul, [l_a, l_b],
    [nop,
        ret(conv(i, bin(l, shr, bin(l, mul, conv(l, l_a), conv(l, l_b)), 16)))]).

    
jmethod('JcFixedPoint', i, jm_div, [l_a, l_b],
    [nop,
        ret(conv(i, bin(l, div, bin(l, shl, conv(l, l_a), 16), conv(l, l_b))))]).

    
jmethod('JcFixedPoint', i, jm_toInt, [l_fixed],
    [nop,
        ret(bin(i, shr, l_fixed, 16))]).

