% Generated Code Do Not Modify

jclass('JcShapeType', 'JObject', [], [f_name = null], [], 'org.allbinary.animation', class).

jmethod('JcShapeType', s, jclinit, [],
    [nop]).

    
jmethod('JcShapeType', s, jnew, [l_name],
    [ret(alloc('JcShapeType', jinit_JcShapeType, [l_name], false))]).

jmethod('JcShapeType', i, jinit_JcShapeType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcShapeType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

