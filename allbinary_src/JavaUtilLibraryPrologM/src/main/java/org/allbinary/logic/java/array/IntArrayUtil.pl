% Generated Code Do Not Modify

jclass('JcIntArrayUtil', 'JObject', [], [], [], 'org.allbinary.logic.java.array', class).

jmethod('JcIntArrayUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcIntArrayUtil', s, jnew, [],
    [ret(alloc('JcIntArrayUtil', jinit_JcIntArrayUtil, [], false))]).

jmethod('JcIntArrayUtil', i, jinit_JcIntArrayUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcIntArrayUtil', s, jm_toString, [l_array],
    [ret(overload(static('JcIntArrayUtil'), [jm_toString__1, jm_toString__2, jm_toString__3], [['['], ['['], ['[']], [l_array]))]).

jmethod('JcIntArrayUtil', s, jm_toString__1, [l_array],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_array)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_appendint, [idx(l_array, l_index)])),
            if(cmp(lt, l_index, alen(l_array)), [
                do(send(l_stringBuffer, jm_append, [", "]))], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcIntArrayUtil', s, jm_toString__2, [l_array],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_array)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, ["{"])),
            for([local(l_index2, 0)], cmp(lt, l_index2, alen(idx(l_array, l_index))), [do(pre(l_index2, i, 1))], [
                do(send(l_stringBuffer, jm_appendint, [conv(i, idx(idx(l_array, l_index), l_index2))])),
                if(cmp(lt, l_index2, bin(i, sub, alen(idx(l_array, l_index)), 1)), [
                    do(send(l_stringBuffer, jm_append, [", "]))], [])]),
            do(send(l_stringBuffer, jm_append, ["}"])),
            if(cmp(lt, l_index, bin(i, sub, alen(l_array), 1)), [
                do(send(l_stringBuffer, jm_append, [jesc(", \\n")]))], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcIntArrayUtil', s, jm_toString__3, [l_array],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_array)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, ["{"])),
            for([local(l_index2, 0)], cmp(lt, l_index2, alen(idx(l_array, l_index))), [do(pre(l_index2, i, 1))], [
                do(send(l_stringBuffer, jm_append, ["{"])),
                for([local(l_index3, 0)], cmp(lt, l_index3, alen(idx(idx(l_array, l_index), l_index2))), [do(pre(l_index3, i, 1))], [
                    do(send(l_stringBuffer, jm_appendint, [conv(i, idx(idx(idx(l_array, l_index), l_index2), l_index3))])),
                    if(cmp(lt, l_index3, bin(i, sub, alen(idx(idx(l_array, l_index), l_index2)), 1)), [
                        do(send(l_stringBuffer, jm_append, [", "]))], [])]),
                do(send(l_stringBuffer, jm_append, ["}"])),
                if(cmp(lt, l_index2, bin(i, sub, alen(idx(l_array, l_index)), 1)), [
                    do(send(l_stringBuffer, jm_append, [", "]))], [])]),
            do(send(l_stringBuffer, jm_append, ["}"])),
            if(cmp(lt, l_index, bin(i, sub, alen(l_array), 1)), [
                do(send(l_stringBuffer, jm_append, [jesc(", \\n")]))], [])]),
        ret(send(l_stringBuffer, jm_toString, []))]).

