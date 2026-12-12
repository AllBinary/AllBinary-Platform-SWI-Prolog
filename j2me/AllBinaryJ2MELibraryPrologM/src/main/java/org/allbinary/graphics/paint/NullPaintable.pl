% Generated Code Do Not Modify

jclass('JcNullPaintable', 'JcPaintable', [], [], ['SINGLETON' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcNullPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, [])),
        set(sf('JcNullPaintable', 'SINGLETON'), new('JcNullPaintable', []))]).

    
jmethod('JcNullPaintable', s, jnew, [],
    [ret(alloc('JcNullPaintable', jinit_JcNullPaintable, [], false))]).

jmethod('JcNullPaintable', i, jinit_JcNullPaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, []))]).

    
jmethod('JcNullPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullPaintable', 'SINGLETON'))]).

