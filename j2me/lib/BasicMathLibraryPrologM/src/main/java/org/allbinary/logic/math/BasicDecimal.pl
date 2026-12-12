% Generated Code Do Not Modify

jclass('JcBasicDecimal', 'JObject', [], [f_units = 0, f_scaled = 0, f_factor = 0, f_factorValue = 0], ['ZERO_BIGDECIMAL' = null], 'org.allbinary.logic.math', class).

jmethod('JcBasicDecimal', s, jclinit, [],
    [nop,
        set(sf('JcBasicDecimal', 'ZERO_BIGDECIMAL'), new('JcBasicDecimal', [0]))]).

    
jmethod('JcBasicDecimal', s, jm_createBigDecimal, [l_bigDecimal],
    [nop,
        ret(new('JcBasicDecimal', [send(l_bigDecimal, jm_getUnscaled, [])]))]).

    
jmethod('JcBasicDecimal', s, jnew, [l_units],
    [ret(alloc('JcBasicDecimal', jinit_JcBasicDecimal, [l_units], false))]).

jmethod('JcBasicDecimal', i, jinit_JcBasicDecimal, [l_units],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_factor), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_FACTOR)),
        set(fld(this, f_factorValue), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_VALUE)),
        set(fld(this, f_units), l_units),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_setint, [l_value],
    [nop,
        set(fld(this, f_units), conv(l, l_value)),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_setlong, [l_value],
    [nop,
        set(fld(this, f_units), l_value),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_set, [l_bigDecimal],
    [nop,
        set(fld(this, f_units), send(l_bigDecimal, jm_getUnscaled, [])),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_addint, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, add, fld(this, f_units), conv(l, l_value))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_addlong, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, add, fld(this, f_units), l_value)),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_add, [l_bigDecimal],
    [nop,
        set(fld(this, f_units), bin(l, add, fld(this, f_units), send(l_bigDecimal, jm_getUnscaled, []))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_subtractint, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, sub, fld(this, f_units), conv(l, l_value))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_subtractlong, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, sub, fld(this, f_units), l_value)),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_subtract, [l_bigDecimal],
    [nop,
        set(fld(this, f_units), bin(l, sub, fld(this, f_units), send(l_bigDecimal, jm_getUnscaled, []))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_multiplyint, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, mul, fld(this, f_units), conv(l, l_value))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_multiplylong, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, mul, fld(this, f_units), l_value)),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_multiply, [l_bigDecimal],
    [nop,
        set(fld(this, f_units), bin(l, mul, fld(this, f_units), send(l_bigDecimal, jm_getUnscaled, []))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_divideint, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, div, fld(this, f_units), conv(l, l_value))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_dividelong, [l_value],
    [nop,
        set(fld(this, f_units), bin(l, div, fld(this, f_units), l_value)),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_divide, [l_bigDecimal],
    [nop,
        set(fld(this, f_units), bin(l, div, fld(this, f_units), send(l_bigDecimal, jm_getUnscaled, []))),
        do(send(this, jm_updateScaled, []))]).

    
jmethod('JcBasicDecimal', i, jm_getUnscaled, [],
    [nop,
        ret(fld(this, f_units))]).

    
jmethod('JcBasicDecimal', i, jm_updateScaled, [],
    [nop,
        set(fld(this, f_scaled), conv(i, bin(l, div, fld(this, f_units), conv(l, fld(this, f_factorValue)))))]).

    
jmethod('JcBasicDecimal', i, jm_getScaled, [],
    [nop,
        ret(fld(this, f_scaled))]).

    
jmethod('JcBasicDecimal', i, jm_toString, [],
    [nop,
        ret(str(fld(this, f_units)))]).

    
jmethod('JcBasicDecimal', i, jm_getScaledFactor, [],
    [nop,
        ret(fld(this, f_factor))]).

    
jmethod('JcBasicDecimal', i, jm_getScaledFactorValue, [],
    [nop,
        ret(fld(this, f_factorValue))]).

