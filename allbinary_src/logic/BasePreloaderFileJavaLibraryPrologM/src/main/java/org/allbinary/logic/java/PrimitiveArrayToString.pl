% Generated Code Do Not Modify

jclass('JcPrimitiveArrayToString', 'JObject', [], [], [], 'org.allbinary.logic.java', class).

jmethod('JcPrimitiveArrayToString', s, jclinit, [],
    [nop]).

jmethod('JcPrimitiveArrayToString', s, jnew, [],
    [ret(alloc('JcPrimitiveArrayToString', jinit_JcPrimitiveArrayToString, [], false))]).

jmethod('JcPrimitiveArrayToString', i, jinit_JcPrimitiveArrayToString, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPrimitiveArrayToString', s, jm_toString, [l_floats],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_floats)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_appendfloat, [idx(l_floats, l_index)]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

