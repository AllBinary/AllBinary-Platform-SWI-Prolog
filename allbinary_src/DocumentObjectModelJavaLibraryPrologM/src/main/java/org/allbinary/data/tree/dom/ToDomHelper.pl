% Generated Code Do Not Modify

jclass('JcToDomHelper', 'JObject', [], [], [], 'org.allbinary.data.tree.dom', class).

jmethod('JcToDomHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcToDomHelper', s, jnew, [],
    [ret(alloc('JcToDomHelper', jinit_JcToDomHelper, [], false))]).

jmethod('JcToDomHelper', i, jinit_JcToDomHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcToDomHelper', s, jm_convertNull, [l_value],
    [nop,
        if(eq(l_value, null), [
            set(l_value, fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING))], []),
        ret(l_value)]).

