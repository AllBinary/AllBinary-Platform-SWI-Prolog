% Generated Code Do Not Modify

jclass('JcFormType', 'JObject', [], [f_name = null], [], 'org.allbinary.graphics.form', class).

jmethod('JcFormType', s, jclinit, [],
    [nop]).

    
jmethod('JcFormType', s, jnew, [l_name],
    [ret(alloc('JcFormType', jinit_JcFormType, [l_name], false))]).

jmethod('JcFormType', i, jinit_JcFormType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcFormType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

