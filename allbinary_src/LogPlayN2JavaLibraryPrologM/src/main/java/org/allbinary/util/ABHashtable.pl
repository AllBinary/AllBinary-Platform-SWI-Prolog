% Generated Code Do Not Modify

jclass('JcABHashtable', 'JcHashtable', [], [], [], 'org.allbinary.util', class).

jmethod('JcABHashtable', s, jclinit, [],
    [nop,
        do(scall('JcHashtable', jclinit, []))]).

    
jmethod('JcABHashtable', s, jnew, [],
    [ret(alloc('JcABHashtable', jinit_JcABHashtable, [], false))]).

jmethod('JcABHashtable', i, jinit_JcABHashtable, [],
    [nop,
        do(nv(this, 'JcHashtable', jinit_JcHashtable, []))]).

    
jmethod('JcABHashtable', i, jm_size, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_size, []))]).

    
jmethod('JcABHashtable', i, jm_isEmpty, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_isEmpty, []))]).

    
jmethod('JcABHashtable', i, jm_elements, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_elements, []))]).

    
jmethod('JcABHashtable', i, jm_contains, [l_value],
    [nop,
        ret(sup(this, 'JcHashtable', jm_contains, [l_value]))]).

    
jmethod('JcABHashtable', i, jm_containsValue, [l_value],
    [nop,
        ret(sup(this, 'JcHashtable', jm_containsValue, [l_value]))]).

    
jmethod('JcABHashtable', i, jm_containsKey, [l_key],
    [nop,
        ret(sup(this, 'JcHashtable', jm_containsKey, [l_key]))]).

    
jmethod('JcABHashtable', i, jm_get, [l_key],
    [nop,
        ret(sup(this, 'JcHashtable', jm_get, [l_key]))]).

    
jmethod('JcABHashtable', i, jm_clear, [],
    [nop,
        do(sup(this, 'JcHashtable', jm_clear, []))]).

    
jmethod('JcABHashtable', i, jm_clone, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_clone, []))]).

    
jmethod('JcABHashtable', i, jm_toString, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_toString, []))]).

    
jmethod('JcABHashtable', i, jm_equals, [l_obj],
    [nop,
        ret(sup(this, 'JcHashtable', jm_equals, [l_obj]))]).

    
jmethod('JcABHashtable', i, jm_hashCode, [],
    [nop,
        ret(sup(this, 'JcHashtable', jm_hashCode, []))]).

