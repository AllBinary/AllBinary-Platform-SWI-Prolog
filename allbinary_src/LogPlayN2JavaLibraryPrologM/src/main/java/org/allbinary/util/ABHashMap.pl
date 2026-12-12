% Generated Code Do Not Modify

jclass('JcABHashMap', 'JcHashMap', [], [], [], 'org.allbinary.util', class).

jmethod('JcABHashMap', s, jclinit, [],
    [nop,
        do(scall('JcHashMap', jclinit, []))]).

jmethod('JcABHashMap', s, jnew, [],
    [ret(alloc('JcABHashMap', jinit_JcABHashMap, [], false))]).

jmethod('JcABHashMap', i, jinit_JcABHashMap, [],
    [do(nv(this, 'JcHashMap', jinit_JcHashMap, []))]).

    
jmethod('JcABHashMap', i, jm_size, [],
    [nop,
        ret(sup(this, 'JcHashMap', jm_size, []))]).

    
jmethod('JcABHashMap', i, jm_isEmpty, [],
    [nop,
        ret(sup(this, 'JcHashMap', jm_isEmpty, []))]).

    
jmethod('JcABHashMap', i, jm_get, [l_key],
    [nop,
        ret(sup(this, 'JcHashMap', jm_get, [l_key]))]).

    
jmethod('JcABHashMap', i, jm_containsKey, [l_key],
    [nop,
        ret(sup(this, 'JcHashMap', jm_containsKey, [l_key]))]).

    
jmethod('JcABHashMap', i, jm_put, [l_key, l_value],
    [nop,
        ret(sup(this, 'JcHashMap', jm_put, [l_key, l_value]))]).

    
jmethod('JcABHashMap', i, jm_putAll, [l_map],
    [nop,
        do(sup(this, 'JcHashMap', jm_putAll, [l_map]))]).

    
jmethod('JcABHashMap', i, jm_remove, [l_key],
    [nop,
        ret(sup(this, 'JcHashMap', jm_remove, [l_key]))]).

    
jmethod('JcABHashMap', i, jm_clear, [],
    [nop,
        do(sup(this, 'JcHashMap', jm_clear, []))]).

    
jmethod('JcABHashMap', i, jm_containsValue, [l_value],
    [nop,
        ret(sup(this, 'JcHashMap', jm_containsValue, [l_value]))]).

    
jmethod('JcABHashMap', i, jm_keySet, [],
    [nop,
        ret(sup(this, 'JcHashMap', jm_keySet, []))]).

    
jmethod('JcABHashMap', i, jm_entrySet, [],
    [nop,
        ret(sup(this, 'JcHashMap', jm_entrySet, []))]).

    
jmethod('JcABHashMap', i, jm_getOrDefault, [l_key, l_defaultValue],
    [nop,
        ret(sup(this, 'JcHashMap', jm_getOrDefault, [l_key, l_defaultValue]))]).

    
jmethod('JcABHashMap', i, jm_putIfAbsent, [l_key, l_value],
    [nop,
        ret(sup(this, 'JcHashMap', jm_putIfAbsent, [l_key, l_value]))]).

    
jmethod('JcABHashMap', i, jm_clone, [],
    [nop,
        ret(sup(this, 'JcHashMap', jm_clone, []))]).

