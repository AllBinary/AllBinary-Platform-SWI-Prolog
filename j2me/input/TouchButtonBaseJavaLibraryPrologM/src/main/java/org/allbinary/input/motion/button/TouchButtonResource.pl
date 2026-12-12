% Generated Code Do Not Modify

jclass('JcTouchButtonResource', 'JObject', [], [f_RESOURCE = null, f_HINT = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonResource', s, jclinit, [],
    [nop]).

    
jmethod('JcTouchButtonResource', s, jnew, [l_resource, l_hint],
    [ret(alloc('JcTouchButtonResource', jinit_JcTouchButtonResource, [l_resource, l_hint], false))]).

jmethod('JcTouchButtonResource', i, jinit_JcTouchButtonResource, [l_resource, l_hint],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_RESOURCE), l_resource),
        set(fld(this, f_HINT), l_hint)]).

