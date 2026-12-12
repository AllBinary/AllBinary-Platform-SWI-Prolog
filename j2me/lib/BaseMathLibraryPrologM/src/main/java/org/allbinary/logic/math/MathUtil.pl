% Generated Code Do Not Modify

jclass('JcMathUtil', 'JObject', [], [f_ACCURACY = 0], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcMathUtil', s, jclinit, [],
    [nop,
        set(sf('JcMathUtil', 'instance'), new('JcMathUtil', []))]).

jmethod('JcMathUtil', s, jnew, [],
    [ret(alloc('JcMathUtil', jinit_JcMathUtil, [], false))]).

jmethod('JcMathUtil', i, jinit_JcMathUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ACCURACY), 100)]).

    
jmethod('JcMathUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMathUtil', 'instance'))]).

    
jmethod('JcMathUtil', i, jm_getTotalDigits, [l_digits],
    [nop,
        local(l_total, 0),
        while(cmp(gt, l_digits, 0), [
            set(l_digits, bin(i, div, l_digits, 10)),
            do(pre(l_total, i, 1))]),
        ret(l_total)]).

    
jmethod('JcMathUtil', i, jm_sqrt, [l_value],
    [nop,
        if(cmp(le, l_value, 1), [
            ret(l_value)], []),
        local(l_accumulated, bin(i, shr, l_value, 1)),
        local(l_result, bin(i, shr, bin(i, add, l_accumulated, bin(i, div, l_value, l_accumulated)), 1)),
        dowhile([
            set(l_accumulated, l_result),
            set(l_result, bin(i, shr, bin(i, add, l_accumulated, bin(i, div, l_value, l_accumulated)), 1))], cmp(gt, l_accumulated, l_result)),
        ret(l_accumulated)]).

    
jmethod('JcMathUtil', i, jm_sqrtd, [l_x],
    [nop,
        if(eq(l_x, 0), [
            ret(conv(d, 0.0))], []),
        if(cmp(lt, l_x, 0), [
            ret(conv(d, neg(d, 1.0)))], []),
        local(l_result, conv(d, l_x)),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_ACCURACY)), [do(pre(l_index, i, 1))], [
            set(l_result, bin(d, div, bin(d, add, l_result, bin(d, div, conv(d, l_x), l_result)), 2.0))]),
        ret(l_result)]).

    
jmethod('JcMathUtil', i, jm_abs, [l_value],
    [nop,
        ret(cond(cmp(lt, l_value, 0), neg(i, l_value), l_value))]).

    
jmethod('JcMathUtil', i, jm_abslong, [l_value],
    [nop,
        ret(cond(cmp(lt, l_value, 0), neg(l, l_value), l_value))]).

    
jmethod('JcMathUtil', i, jm_min, [l_value, l_value2],
    [nop,
        ret(cond(cmp(le, l_value, l_value2), l_value, l_value2))]).

    
jmethod('JcMathUtil', i, jm_max, [l_value, l_value2],
    [nop,
        ret(cond(cmp(ge, l_value, l_value2), l_value, l_value2))]).

