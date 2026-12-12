% Generated Code Do Not Modify

jclass('JcNullLocationPaintable', 'JcLocationPaintable', [], [], ['instanceC' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcNullLocationPaintable', s, jclinit, [],
    [nop,
        do(scall('JcLocationPaintable', jclinit, [])),
        set(sf('JcNullLocationPaintable', 'instanceC'), new('JcNullLocationPaintable', []))]).

jmethod('JcNullLocationPaintable', s, jnew, [],
    [ret(alloc('JcNullLocationPaintable', jinit_JcNullLocationPaintable, [], false))]).

jmethod('JcNullLocationPaintable', i, jinit_JcNullLocationPaintable, [],
    [do(nv(this, 'JcLocationPaintable', jinit_JcLocationPaintable, []))]).

    
jmethod('JcNullLocationPaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullLocationPaintable', 'instanceC'))]).

