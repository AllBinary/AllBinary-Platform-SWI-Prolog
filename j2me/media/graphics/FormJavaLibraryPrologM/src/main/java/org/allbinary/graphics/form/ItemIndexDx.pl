% Generated Code Do Not Modify

jclass('JcItemIndexDx', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.form', class).

jmethod('JcItemIndexDx', s, jclinit, [],
    [nop,
        set(sf('JcItemIndexDx', 'instance'), new('JcItemIndexDx', []))]).

jmethod('JcItemIndexDx', s, jnew, [],
    [ret(alloc('JcItemIndexDx', jinit_JcItemIndexDx, [], false))]).

jmethod('JcItemIndexDx', i, jinit_JcItemIndexDx, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcItemIndexDx', s, jm_getInstance, [],
    [nop,
        ret(sf('JcItemIndexDx', 'instance'))]).

    
jmethod('JcItemIndexDx', i, jm_getDx, [l_index, l_item, l_dx, l_dy],
    [nop,
        ret(0)]).

