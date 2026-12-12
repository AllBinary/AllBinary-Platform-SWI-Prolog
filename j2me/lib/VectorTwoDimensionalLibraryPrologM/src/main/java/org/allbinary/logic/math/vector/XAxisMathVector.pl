% Generated Code Do Not Modify

jclass('JcXAxisMathVector', 'JcMathVector', [], [], [], 'org.allbinary.logic.math.vector', class).

jmethod('JcXAxisMathVector', s, jclinit, [],
    [nop,
        do(scall('JcMathVector', jclinit, []))]).

    
jmethod('JcXAxisMathVector', s, jnew, [l_magnitudeBasicDecimal, l_direction],
    [ret(alloc('JcXAxisMathVector', jinit_JcXAxisMathVector, [l_magnitudeBasicDecimal, l_direction], false))]).

jmethod('JcXAxisMathVector', i, jinit_JcXAxisMathVector, [l_magnitudeBasicDecimal, l_direction],
    [nop,
        do(nv(this, 'JcMathVector', jinit_JcMathVector, [l_magnitudeBasicDecimal, l_direction])),
        do(send(this, jm_calculate, []))]).

    
jmethod('JcXAxisMathVector', i, jm_calculate, [],
    [nop,
        local(l_result, scall('JcYAxisMathVectorUtil', jm_calculate, [send(send(this, jm_getMagnitude, []), jm_getUnscaled, []), send(this, jm_getDirection, [])])),
        set(fld(this, f_resultBasicDecimal), new('JcBasicDecimal', [l_result]))]).

