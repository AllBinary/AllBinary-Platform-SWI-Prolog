% Generated Code Do Not Modify

jclass('JcColorUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcColorUtil', s, jclinit, [],
    [nop,
        set(sf('JcColorUtil', 'instance'), new('JcColorUtil', []))]).

jmethod('JcColorUtil', s, jnew, [],
    [ret(alloc('JcColorUtil', jinit_JcColorUtil, [], false))]).

jmethod('JcColorUtil', i, jinit_JcColorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcColorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorUtil', 'instance'))]).

    
jmethod('JcColorUtil', i, jm_isGreyishOrWhiteLike, [l_color],
    [nop,
        if(or(or(cmp(gt, rt(math_abs, [bin(i, sub, send(l_color, jm_getRed, []), send(l_color, jm_getGreen, []))]), 20), cmp(gt, rt(math_abs, [bin(i, sub, send(l_color, jm_getRed, []), send(l_color, jm_getBlue, []))]), 20)), cmp(gt, rt(math_abs, [bin(i, sub, send(l_color, jm_getGreen, []), send(l_color, jm_getBlue, []))]), 20)), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcColorUtil', i, jm_isDark, [l_color],
    [nop,
        if(and(and(cmp(lt, send(l_color, jm_getRed, []), 0x77), cmp(lt, send(l_color, jm_getRed, []), 0x77)), cmp(lt, send(l_color, jm_getRed, []), 0x77)), [
            ret(true)], []),
        ret(false)]).

