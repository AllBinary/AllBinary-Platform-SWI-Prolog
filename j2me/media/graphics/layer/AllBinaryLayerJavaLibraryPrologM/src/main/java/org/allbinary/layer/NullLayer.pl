% Generated Code Do Not Modify

jclass('JcNullLayer', 'JcLayer', [], [], ['instance' = null], 'org.allbinary.layer', class).

jmethod('JcNullLayer', s, jclinit, [],
    [nop,
        do(scall('JcLayer', jclinit, [])),
        set(sf('JcNullLayer', 'instance'), new('JcNullLayer', []))]).

    
jmethod('JcNullLayer', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullLayer', 'instance'))]).

    
jmethod('JcNullLayer', s, jnew, [],
    [ret(alloc('JcNullLayer', jinit_JcNullLayer, [], false))]).

jmethod('JcNullLayer', i, jinit_JcNullLayer, [],
    [nop,
        do(nv(this, 'JcLayer', jinit_JcLayer, [0, 0]))]).

    
jmethod('JcNullLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLayer', jm_paint, [l_graphics]))], [])]).

