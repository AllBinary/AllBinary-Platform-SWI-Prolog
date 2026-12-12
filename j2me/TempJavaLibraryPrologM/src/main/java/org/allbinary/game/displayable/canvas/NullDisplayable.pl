% Generated Code Do Not Modify

jclass('JcNullDisplayable', 'JcCanvas', [], [], ['SINGLETON' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNullDisplayable', s, jclinit, [],
    [nop,
        do(scall('JcCanvas', jclinit, [])),
        set(sf('JcNullDisplayable', 'SINGLETON'), new('JcNullDisplayable', []))]).

    
jmethod('JcNullDisplayable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullDisplayable', 'SINGLETON'))]).

    
jmethod('JcNullDisplayable', s, jnew, [],
    [ret(alloc('JcNullDisplayable', jinit_JcNullDisplayable, [], false))]).

jmethod('JcNullDisplayable', i, jinit_JcNullDisplayable, [],
    [nop,
        do(nv(this, 'JcCanvas', jinit_JcCanvas, []))]).

    
jmethod('JcNullDisplayable', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCanvas', jm_paint, [l_graphics]))], [])]).

