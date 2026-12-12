% Generated Code Do Not Modify

jclass('JcOrderedObjectArrayPermutationUtil', 'JObject', [], [f_TOTAL_ITERATIONS_TABLE = null, f_FINISHED = null], ['instance' = null], 'org.allbinary.logic.math.permutations', class).

jmethod('JcOrderedObjectArrayPermutationUtil', s, jclinit, [],
    [nop,
        set(sf('JcOrderedObjectArrayPermutationUtil', 'instance'), new('JcOrderedObjectArrayPermutationUtil', []))]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOrderedObjectArrayPermutationUtil', 'instance'))]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', s, jnew, [],
    [ret(alloc('JcOrderedObjectArrayPermutationUtil', jinit_JcOrderedObjectArrayPermutationUtil, [], false))]).

jmethod('JcOrderedObjectArrayPermutationUtil', i, jinit_JcOrderedObjectArrayPermutationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TOTAL_ITERATIONS_TABLE), "Total Iterations: "),
        set(fld(this, f_FINISHED), jesc("\\nFINISHED"))]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', i, jm_getNext, [l_data],
    [nop,
        local(l_length, alen(l_data)),
        local(l_i, bin(i, sub, l_length, 1)),
        local(l_tsUtil, scall('JcTsUtil', jm_getInstance, [])),
        while(cmp(ge, send(l_tsUtil, jm_hashCode, [idx(l_data, bin(i, sub, l_i, 1))]), send(l_tsUtil, jm_hashCode, [idx(l_data, l_i)])), [
            set(l_i, bin(i, sub, l_i, 1))]),
        local(l_j, l_length),
        while(cmp(le, send(l_tsUtil, jm_hashCode, [idx(l_data, bin(i, sub, l_j, 1))]), send(l_tsUtil, jm_hashCode, [idx(l_data, bin(i, sub, l_i, 1))])), [
            set(l_j, bin(i, sub, l_j, 1))]),
        do(send(this, jm_swap, [l_data, bin(i, sub, l_i, 1), bin(i, sub, l_j, 1)])),
        do(pre(l_i, i, 1)),
        set(l_j, l_length),
        while(cmp(lt, l_i, l_j), [
            do(send(this, jm_swap, [l_data, bin(i, sub, l_i, 1), bin(i, sub, l_j, 1)])),
            do(pre(l_i, i, 1)),
            do(pre(l_j, i, -1))])]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', i, jm_swap, [l_data, l_a, l_b],
    [nop,
        local(l_temp, idx(l_data, l_a)),
        set(idx(l_data, l_a), idx(l_data, l_b)),
        set(idx(l_data, l_b), l_temp)]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', i, jm_factorial, [l_dataLength],
    [nop,
        local(l_temp, 1),
        if(cmp(gt, l_dataLength, 1), [
            for([local(l_i, 1)], cmp(le, l_i, l_dataLength), [do(pre(l_i, i, 1))], [
                set(l_temp, bin(l, mul, l_temp, conv(l, l_i)))])], []),
        ret(l_temp)]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', i, jm_generate, [l_data, l_visitor],
    [nop,
        local(l_iterations, send(this, jm_factorial, [alen(l_data)])),
        do(rt(print, [str(fld(this, f_TOTAL_ITERATIONS_TABLE))])),
        do(rt(println, [str(l_iterations)])),
        for([local(l_count, 0)], cmp(lt, l_count, bin(l, sub, l_iterations, 1)), [do(pre(l_count, l, 1))], [
            do(send(this, jm_getNext, [l_data])),
            do(send(l_visitor, jm_visit, [this]))]),
        do(rt(println, [str(fld(this, f_FINISHED))]))]).

    
jmethod('JcOrderedObjectArrayPermutationUtil', s, jm_main, [l_args],
    [nop,
        local(l_TOTAL, 7),
        local(l_data, newarr([l_TOTAL], null)),
        for([local(l_i, 0)], cmp(lt, l_i, l_TOTAL), [do(pre(l_i, i, 1))], [
            set(idx(l_data, l_i), new('JcComparableObject', []))]),
        do(scall('JcArrays', jm_sort, [l_data])),
        local(l_permutationVisitor, new('JcObjectPermutationVisitor', [l_data])),
        local(l_ORIGINAL_DATA_LABEL, "Original Data: "),
        do(rt(print, [str(l_ORIGINAL_DATA_LABEL)])),
        do(send(l_permutationVisitor, jm_visit, [l_data])),
        do(send(scall('JcOrderedObjectArrayPermutationUtil', jm_getInstance, []), jm_generate, [l_data, l_permutationVisitor]))]).

