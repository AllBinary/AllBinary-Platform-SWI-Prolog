% Generated Code Do Not Modify

jclass('JcJ2SEMath', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcJ2SEMath', s, jclinit, [],
    [nop,
        set(sf('JcJ2SEMath', 'instance'), new('JcJ2SEMath', []))]).

jmethod('JcJ2SEMath', s, jnew, [],
    [ret(alloc('JcJ2SEMath', jinit_JcJ2SEMath, [], false))]).

jmethod('JcJ2SEMath', i, jinit_JcJ2SEMath, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcJ2SEMath', s, jm_getInstance, [],
    [nop,
        ret(sf('JcJ2SEMath', 'instance'))]).

    
jmethod('JcJ2SEMath', i, jm_round, [l_value],
    [nop,
        ret(rt(math_round, [l_value]))]).

    
jmethod('JcJ2SEMath', i, jm_abs, [l_value],
    [nop,
        ret(cond(cmp(lt, l_value, 0.0), neg(d, l_value), l_value))]).

    
jmethod('JcJ2SEMath', i, jm_absdouble, [l_value],
    [nop,
        ret(cond(cmp(lt, l_value, 0.0), neg(d, l_value), l_value))]).

