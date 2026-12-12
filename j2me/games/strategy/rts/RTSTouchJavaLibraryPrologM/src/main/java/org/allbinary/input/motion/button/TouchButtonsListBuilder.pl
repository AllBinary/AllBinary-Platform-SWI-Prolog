% Generated Code Do Not Modify

jclass('JcTouchButtonsListBuilder', 'JcBaseTouchInput', [], [f_baseTouchInputList = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsListBuilder', s, jclinit, [],
    [nop,
        do(scall('JcBaseTouchInput', jclinit, []))]).

jmethod('JcTouchButtonsListBuilder', s, jnew, [],
    [ret(alloc('JcTouchButtonsListBuilder', jinit_JcTouchButtonsListBuilder, [], false))]).

jmethod('JcTouchButtonsListBuilder', i, jinit_JcTouchButtonsListBuilder, [],
    [do(nv(this, 'JcBaseTouchInput', jinit_JcBaseTouchInput, [])),
        set(fld(this, f_baseTouchInputList), new('JcBasicArrayListD', []))]).

    
jmethod('JcTouchButtonsListBuilder', i, jm_addList, [l_list],
    [nop,
        local(l_size, send(fld(this, f_baseTouchInputList), jm_size, [])),
        local(l_baseTouchInput, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_baseTouchInput, send(fld(this, f_baseTouchInputList), jm_get, [l_index])),
            do(send(l_list, jm_addAllList, [send(l_baseTouchInput, jm_getList, [])]))])]).

    
jmethod('JcTouchButtonsListBuilder', i, jm_add, [l_baseTouchInput],
    [nop,
        do(send(fld(this, f_baseTouchInputList), jm_add, [l_baseTouchInput]))]).

