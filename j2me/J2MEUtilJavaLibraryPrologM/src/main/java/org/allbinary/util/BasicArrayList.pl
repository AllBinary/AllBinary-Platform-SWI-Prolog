% Generated Code Do Not Modify

jclass('JcBasicArrayList', 'JObject', [], [f_arrayUtil = null, f_objectArray = null, f_currentIndex = 0], ['SIZE' = null], 'org.allbinary.util', class).

jmethod('JcBasicArrayList', s, jclinit, [],
    [nop,
        set(sf('JcBasicArrayList', 'SIZE'), ", Size: ")]).

    
jmethod('JcBasicArrayList', s, jnew, [l_objectArray],
    [ret(alloc('JcBasicArrayList', jinit_JcBasicArrayList, [l_objectArray], false))]).

jmethod('JcBasicArrayList', i, jinit_JcBasicArrayList, [l_objectArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_arrayUtil), scall('JcArrayUtil', jm_getInstance, [])),
        set(fld(this, f_currentIndex), 0),
        set(fld(this, f_objectArray), l_objectArray)]).

    
jmethod('JcBasicArrayList', i, jm_addAt, [l_index, l_element],
    [nop,
        if(or(cmp(gt, l_index, fld(this, f_currentIndex)), cmp(lt, l_index, 0)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [sf('JcBasicArrayList', 'SIZE')])),
            do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentIndex)])),
            throw(new('JcIndexOutOfBoundsException', [send(l_stringBuffer, jm_toString, [])]))], []),
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentIndex), 1)])),
        do(rt(arraycopy, [fld(this, f_objectArray), l_index, fld(this, f_objectArray), bin(i, add, l_index, 1), bin(i, sub, fld(this, f_currentIndex), l_index)])),
        set(idx(fld(this, f_objectArray), l_index), l_element),
        do(pre(fld(this, f_currentIndex), i, 1))]).

    
jmethod('JcBasicArrayList', i, jm_add, [l_anyType],
    [nop,
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentIndex), 1)])),
        set(idx(fld(this, f_objectArray), post(fld(this, f_currentIndex), i, 1)), l_anyType),
        ret(true)]).

    
jmethod('JcBasicArrayList', i, jm_removeAt, [l_index],
    [nop,
        if(cmp(ge, l_index, fld(this, f_currentIndex)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [sf('JcBasicArrayList', 'SIZE')])),
            do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentIndex)])),
            throw(new('JcIndexOutOfBoundsException', [send(l_stringBuffer, jm_toString, [])]))], []),
        local(l_oldValue, idx(fld(this, f_objectArray), l_index)),
        local(l_numMoved, bin(i, sub, bin(i, sub, fld(this, f_currentIndex), l_index), 1)),
        if(cmp(gt, l_numMoved, 0), [
            do(rt(arraycopy, [fld(this, f_objectArray), bin(i, add, l_index, 1), fld(this, f_objectArray), l_index, l_numMoved]))], []),
        set(idx(fld(this, f_objectArray), pre(fld(this, f_currentIndex), i, -1)), null),
        ret(l_oldValue)]).

    
jmethod('JcBasicArrayList', i, jm_remove, [l_anyType],
    [nop,
        if(eq(l_anyType, null), [
            for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_currentIndex)), [do(pre(l_index, i, 1))], [
                if(eq(idx(fld(this, f_objectArray), l_index), null), [
                    local(l_numMoved, bin(i, sub, bin(i, sub, fld(this, f_currentIndex), l_index), 1)),
                    if(cmp(gt, l_numMoved, 0), [
                        do(rt(arraycopy, [fld(this, f_objectArray), bin(i, add, l_index, 1), fld(this, f_objectArray), l_index, l_numMoved]))], []),
                    set(idx(fld(this, f_objectArray), pre(fld(this, f_currentIndex), i, -1)), null),
                    ret(true)], [])])], [
            for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_currentIndex)), [do(pre(l_index, i, 1))], [
                if(or(eq(l_anyType, idx(fld(this, f_objectArray), l_index)), send(l_anyType, jm_equals, [idx(fld(this, f_objectArray), l_index)])), [
                    local(l_numMoved, bin(i, sub, bin(i, sub, fld(this, f_currentIndex), l_index), 1)),
                    if(cmp(gt, l_numMoved, 0), [
                        do(rt(arraycopy, [fld(this, f_objectArray), bin(i, add, l_index, 1), fld(this, f_objectArray), l_index, l_numMoved]))], []),
                    set(idx(fld(this, f_objectArray), pre(fld(this, f_currentIndex), i, -1)), null),
                    ret(true)], [])])]),
        ret(false)]).

    
jmethod('JcBasicArrayList', i, jm_removeAll2, [l_list],
    [nop,
        local(l_result, true),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(send(this, jm_remove, [send(l_list, jm_get, [l_index])]), [], [
                set(l_result, false)])]),
        ret(l_result)]).

    
jmethod('JcBasicArrayList', i, jm_addAll2, [l_list],
    [nop,
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentIndex), fld(l_list, f_currentIndex))])),
        local(l_listSize, fld(l_list, f_currentIndex)),
        for([local(l_index, 0)], cmp(lt, l_index, l_listSize), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_objectArray), post(fld(this, f_currentIndex), i, 1)), idx(fld(l_list, f_objectArray), l_index))]),
        ret(true)]).

    
jmethod('JcBasicArrayList', i, jm_addAllList, [l_list],
    [nop,
        local(l_newObjectArray, send(l_list, jm_toArray, [])),
        ret(send(this, jm_addAll, [l_newObjectArray]))]).

    
jmethod('JcBasicArrayList', i, jm_addAll, [l_newObjectArray],
    [nop,
        local(l_numSize, alen(l_newObjectArray)),
        do(send(this, jm_ensureCapacity, [bin(i, add, fld(this, f_currentIndex), l_numSize)])),
        do(rt(arraycopy, [l_newObjectArray, 0, fld(this, f_objectArray), fld(this, f_currentIndex), l_numSize])),
        set(fld(this, f_currentIndex), bin(i, add, fld(this, f_currentIndex), l_numSize)),
        ret(ne(l_numSize, 0))]).

    
jmethod('JcBasicArrayList', i, jm_ensureCapacity, [l_minSize],
    [nop,
        local(l_oldCapacity, alen(fld(this, f_objectArray))),
        if(cmp(gt, l_minSize, l_oldCapacity), [
            local(l_newCapacity, bin(i, add, bin(i, shr, bin(i, mul, l_oldCapacity, 3), 1), 1)),
            if(cmp(lt, l_newCapacity, l_minSize), [
                set(l_newCapacity, l_minSize)], []),
            set(fld(this, f_objectArray), send(fld(this, f_arrayUtil), jm_copyOf, [fld(this, f_objectArray), l_newCapacity]))], [])]).

    
jmethod('JcBasicArrayList', i, jm_trimToSize, [],
    [nop,
        local(l_oldCapacity, alen(fld(this, f_objectArray))),
        if(cmp(lt, fld(this, f_currentIndex), l_oldCapacity), [
            set(fld(this, f_objectArray), send(fld(this, f_arrayUtil), jm_copyOf, [fld(this, f_objectArray), fld(this, f_currentIndex)]))], [])]).

    
jmethod('JcBasicArrayList', i, jm_indexOf, [l_anyType],
    [nop,
        if(eq(l_anyType, null), [
            for([local(l_i, 0)], cmp(lt, l_i, fld(this, f_currentIndex)), [do(pre(l_i, i, 1))], [
                if(eq(idx(fld(this, f_objectArray), l_i), null), [
                    ret(l_i)], [])])], [
            for([local(l_i, 0)], cmp(lt, l_i, fld(this, f_currentIndex)), [do(pre(l_i, i, 1))], [
                if(send(l_anyType, jm_equals, [idx(fld(this, f_objectArray), l_i)]), [
                    ret(l_i)], [])])]),
        ret(neg(i, 1))]).

    
jmethod('JcBasicArrayList', i, jm_lastIndexOf, [l_anyType],
    [nop,
        if(eq(l_anyType, null), [
            for([local(l_i, bin(i, sub, fld(this, f_currentIndex), 1))], cmp(ge, l_i, 0), [do(pre(l_i, i, -1))], [
                if(eq(idx(fld(this, f_objectArray), l_i), null), [
                    ret(l_i)], [])])], [
            for([local(l_i, bin(i, sub, fld(this, f_currentIndex), 1))], cmp(ge, l_i, 0), [do(pre(l_i, i, -1))], [
                if(send(l_anyType, jm_equals, [idx(fld(this, f_objectArray), l_i)]), [
                    ret(l_i)], [])])]),
        ret(neg(i, 1))]).

    
jmethod('JcBasicArrayList', i, jm_get, [l_index],
    [nop,
        if(cmp(ge, l_index, fld(this, f_currentIndex)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [sf('JcBasicArrayList', 'SIZE')])),
            do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentIndex)])),
            throw(new('JcIndexOutOfBoundsException', [send(l_stringBuffer, jm_toString, [])]))], []),
        ret(idx(fld(this, f_objectArray), l_index))]).

    
jmethod('JcBasicArrayList', i, jm_set, [l_index, l_element],
    [nop,
        if(cmp(ge, l_index, fld(this, f_currentIndex)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_index])),
            do(send(l_stringBuffer, jm_append, [sf('JcBasicArrayList', 'SIZE')])),
            do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentIndex)])),
            throw(new('JcIndexOutOfBoundsException', [send(l_stringBuffer, jm_toString, [])]))], []),
        local(l_oldValue, idx(fld(this, f_objectArray), l_index)),
        set(idx(fld(this, f_objectArray), l_index), l_element),
        ret(l_oldValue)]).

    
jmethod('JcBasicArrayList', i, jm_clear, [],
    [nop,
        for([local(l_i, 0)], cmp(lt, l_i, fld(this, f_currentIndex)), [do(pre(l_i, i, 1))], [
            set(idx(fld(this, f_objectArray), l_i), null)]),
        set(fld(this, f_currentIndex), 0)]).

    
jmethod('JcBasicArrayList', i, jm_size, [],
    [nop,
        ret(fld(this, f_currentIndex))]).

    
jmethod('JcBasicArrayList', i, jm_isEmpty, [],
    [nop,
        ret(eq(fld(this, f_currentIndex), 0))]).

    
jmethod('JcBasicArrayList', i, jm_contains, [l_anyType],
    [nop,
        ret(cmp(ge, send(this, jm_indexOf, [l_anyType]), 0))]).

    
jmethod('JcBasicArrayList', i, jm_toArray, [],
    [nop,
        ret(send(fld(this, f_arrayUtil), jm_copyOf, [fld(this, f_objectArray), fld(this, f_currentIndex)]))]).

    
jmethod('JcBasicArrayList', i, jm_toArrayType, [l_objectArray],
    [nop,
        if(cmp(lt, alen(l_objectArray), fld(this, f_currentIndex)), [
            ret(send(fld(this, f_arrayUtil), jm_copyOfType, [fld(this, f_objectArray), fld(this, f_currentIndex), send(l_objectArray, jm_getClass, [])]))], []),
        do(rt(arraycopy, [fld(this, f_objectArray), 0, l_objectArray, 0, fld(this, f_currentIndex)])),
        if(cmp(gt, alen(l_objectArray), fld(this, f_currentIndex)), [
            set(idx(l_objectArray, fld(this, f_currentIndex)), null)], []),
        ret(l_objectArray)]).

    
jmethod('JcBasicArrayList', i, jm_clone, [],
    [nop,
        local(l_size, send(this, jm_size, [])),
        local(l_list, new('JcBasicArrayListS', [l_size])),
        local(l_anyType, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_anyType, idx(fld(this, f_objectArray), l_index)),
            do(send(l_list, jm_add, [l_anyType]))]),
        ret(l_list)]).

    
jmethod('JcBasicArrayList', i, jm_toString, [],
    [nop,
        local(l_COMMA_SEP, fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA_SEP)),
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_currentIndex)), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(idx(fld(this, f_objectArray), l_index), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [l_COMMA_SEP]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

