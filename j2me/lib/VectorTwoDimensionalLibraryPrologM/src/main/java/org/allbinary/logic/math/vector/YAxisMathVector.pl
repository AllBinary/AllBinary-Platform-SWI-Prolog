% Generated Code Do Not Modify

jclass('JcYAxisMathVector', 'JcMathVector', [], [], [], 'org.allbinary.logic.math.vector', class).

jmethod('JcYAxisMathVector', s, jclinit, [],
    [nop,
        do(scall('JcMathVector', jclinit, []))]).

    
jmethod('JcYAxisMathVector', s, jnew, [l_magnitudeBasicDecimal, l_direction],
    [ret(alloc('JcYAxisMathVector', jinit_JcYAxisMathVector, [l_magnitudeBasicDecimal, l_direction], false))]).

jmethod('JcYAxisMathVector', i, jinit_JcYAxisMathVector, [l_magnitudeBasicDecimal, l_direction],
    [nop,
        do(nv(this, 'JcMathVector', jinit_JcMathVector, [l_magnitudeBasicDecimal, l_direction])),
        do(send(this, jm_calculate, []))]).

    
jmethod('JcYAxisMathVector', i, jm_getResult, [],
    [nop,
        ret(fld(this, f_resultBasicDecimal))]).

    
jmethod('JcYAxisMathVector', i, jm_calculate, [],
    [nop,
        local(l_result, scall('JcYAxisMathVectorUtil', jm_calculate, [send(send(this, jm_getMagnitude, []), jm_getUnscaled, []), send(this, jm_getDirection, [])])),
        set(fld(this, f_resultBasicDecimal), new('JcBasicDecimal', [l_result]))]).

