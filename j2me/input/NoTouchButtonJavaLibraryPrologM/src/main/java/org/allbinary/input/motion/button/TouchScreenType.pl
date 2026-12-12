% Generated Code Do Not Modify

jclass('JcTouchScreenType', 'JObject', [], [f_name = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenType', s, jclinit, [],
    [nop]).

    
jmethod('JcTouchScreenType', s, jnew, [l_name],
    [ret(alloc('JcTouchScreenType', jinit_JcTouchScreenType, [l_name], false))]).

jmethod('JcTouchScreenType', i, jinit_JcTouchScreenType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcTouchScreenType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcTouchScreenType', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getName, []))]).

