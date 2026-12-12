% Generated Code Do Not Modify

jclass('JcABStack', 'JcStack', [], [], [], 'org.allbinary.util', class).

jmethod('JcABStack', s, jclinit, [],
    [nop,
        do(scall('JcStack', jclinit, []))]).

jmethod('JcABStack', s, jnew, [],
    [ret(alloc('JcABStack', jinit_JcABStack, [], false))]).

jmethod('JcABStack', i, jinit_JcABStack, [],
    [do(nv(this, 'JcStack', jinit_JcStack, []))]).

    
jmethod('JcABStack', i, jm_push, [l_item],
    [nop,
        if(any([and(ne(l_item, null), not(inst(l_item, 'JcE')))]), [ret(sup(this, 'JcStack', jm_push, [l_item]))], []),
        ret(sup(this, 'JcStack', jm_push, [l_item]))]).

    
jmethod('JcABStack', i, jm_pop, [],
    [nop,
        ret(sup(this, 'JcStack', jm_pop, []))]).

    
jmethod('JcABStack', i, jm_peek, [],
    [nop,
        ret(sup(this, 'JcStack', jm_peek, []))]).

    
jmethod('JcABStack', i, jm_empty, [],
    [nop,
        ret(sup(this, 'JcStack', jm_empty, []))]).

    
jmethod('JcABStack', i, jm_search, [l_obj],
    [nop,
        ret(sup(this, 'JcStack', jm_search, [l_obj]))]).

    
jmethod('JcABStack', i, jm_removeElement, [l_obj],
    [nop,
        ret(sup(this, 'JcStack', jm_removeElement, [l_obj]))]).

