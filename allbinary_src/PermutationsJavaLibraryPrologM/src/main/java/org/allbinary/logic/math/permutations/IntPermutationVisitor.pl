% Generated Code Do Not Modify

jclass('JcIntPermutationVisitor', 'JcVisitor', [], [f_data = null, f_stringBuilder = null], [], 'org.allbinary.logic.math.permutations', class).

jmethod('JcIntPermutationVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcIntPermutationVisitor', s, jnew, [l_data],
    [ret(alloc('JcIntPermutationVisitor', jinit_JcIntPermutationVisitor, [l_data], false))]).

jmethod('JcIntPermutationVisitor', i, jinit_JcIntPermutationVisitor, [l_data],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_stringBuilder), new('JcStringMaker', [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcIntPermutationVisitor', i, jm_visit, [l_anyType],
    [nop,
        do(send(fld(this, f_stringBuilder), jm_delete, [0, send(fld(this, f_stringBuilder), jm_length, [])])),
        do(send(this, jm_print, [fld(this, f_data), fld(this, f_stringBuilder)])),
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcIntPermutationVisitor', i, jm_print, [l_data],
    [nop,
        local(l_stringBuilder, new('JcStringMaker', [])),
        do(send(this, jm_print, [l_data, l_stringBuilder]))]).

    
jmethod('JcIntPermutationVisitor', i, jm_print, [l_data, l_stringBuilder],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_size, alen(l_data)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            do(send(l_stringBuilder, jm_appendint, [idx(l_data, l_i)])),
            do(send(l_stringBuilder, jm_append, [fld(l_commonSeps, f_SPACE)]))]),
        do(rt(println, [str(send(l_stringBuilder, jm_toString, []))]))]).

