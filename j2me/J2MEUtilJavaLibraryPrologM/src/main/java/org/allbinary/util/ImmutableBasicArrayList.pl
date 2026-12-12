% Generated Code Do Not Modify

jclass('JcImmutableBasicArrayList', 'JcBasicArrayListS', [], [f_name = null], [], 'org.allbinary.util', class).

jmethod('JcImmutableBasicArrayList', s, jclinit, [],
    [nop,
        do(scall('JcBasicArrayListS', jclinit, []))]).

    
jmethod('JcImmutableBasicArrayList', s, jnew, [l_name, l_size],
    [ret(alloc('JcImmutableBasicArrayList', jinit_JcImmutableBasicArrayList, [l_name, l_size], false))]).

jmethod('JcImmutableBasicArrayList', i, jinit_JcImmutableBasicArrayList, [l_name, l_size],
    [nop,
        do(nv(this, 'JcBasicArrayListS', jinit_JcBasicArrayListS, [l_size])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcImmutableBasicArrayList', i, jm_add, [l_e],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(this, f_name), this])),
        ret(true)]).

    
jmethod('JcImmutableBasicArrayList', i, jm_addAt, [l_index, l_element],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(this, f_name), this]))]).

    
jmethod('JcImmutableBasicArrayList', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

