% Generated Code Do Not Modify

jclass('JcTouchButtonFactory', 'JObject', [], [f_LIST = null, f_list = null, f_savedList = null, f_saved = false], ['SINGLETON' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchButtonFactory', 'SINGLETON'), new('JcTouchButtonFactory', []))]).

    
jmethod('JcTouchButtonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonFactory', 'SINGLETON'))]).

    
jmethod('JcTouchButtonFactory', s, jnew, [],
    [ret(alloc('JcTouchButtonFactory', jinit_JcTouchButtonFactory, [], false))]).

jmethod('JcTouchButtonFactory', i, jinit_JcTouchButtonFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LIST), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_list), fld(this, f_LIST)),
        set(fld(this, f_savedList), fld(this, f_LIST)),
        set(fld(this, f_saved), false)]).

    
jmethod('JcTouchButtonFactory', i, jm_defaultList, [],
    [nop,
        set(fld(this, f_list), fld(this, f_LIST)),
        do(send(this, jm_toggle, [false, fld(this, f_LIST)]))]).

    
jmethod('JcTouchButtonFactory', i, jm_toggle, [l_save, l_list],
    [nop,
        if(ne(l_list, send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])), [
            set(fld(this, f_savedList), l_list),
            if(not(fld(this, f_saved)), [
                set(fld(this, f_list), fld(this, f_savedList))], [])], [
            if(l_save, [
                if(not(fld(this, f_saved)), [
                    set(fld(this, f_saved), true),
                    set(fld(this, f_savedList), fld(this, f_list)),
                    set(fld(this, f_list), fld(this, f_LIST))], [])], [
                set(fld(this, f_list), fld(this, f_savedList)),
                set(fld(this, f_saved), false)])])]).

    
jmethod('JcTouchButtonFactory', i, jm_setList, [l_list],
    [nop,
        if(eq(l_list, null), [
            throw(new('JcException', ["Null List"]))], []),
        set(fld(this, f_list), l_list)]).

    
jmethod('JcTouchButtonFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

