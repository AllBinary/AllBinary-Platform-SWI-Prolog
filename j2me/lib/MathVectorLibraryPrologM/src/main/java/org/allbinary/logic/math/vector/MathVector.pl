% Generated Code Do Not Modify

jclass('JcMathVector', 'JObject', ['JcMathVectorInterface'], [f_magnitudeBasicDecimal = null, f_direction = 0, f_resultBasicDecimal = null], [], 'org.allbinary.logic.math.vector', class).

jmethod('JcMathVector', s, jclinit, [],
    [nop]).

    
jmethod('JcMathVector', s, jnew, [l_magnitudeBasicDecimal, l_direction],
    [ret(alloc('JcMathVector', jinit_JcMathVector, [l_magnitudeBasicDecimal, l_direction], false))]).

jmethod('JcMathVector', i, jinit_JcMathVector, [l_magnitudeBasicDecimal, l_direction],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_magnitudeBasicDecimal), l_magnitudeBasicDecimal),
        set(fld(this, f_direction), l_direction)]).

    
jmethod('JcMathVector', i, jm_getMagnitude, [],
    [nop,
        ret(fld(this, f_magnitudeBasicDecimal))]).

    
jmethod('JcMathVector', i, jm_getDirection, [],
    [nop,
        ret(fld(this, f_direction))]).

    
jmethod('JcMathVector', i, jm_getResult, [],
    [nop,
        ret(fld(this, f_resultBasicDecimal))]).

