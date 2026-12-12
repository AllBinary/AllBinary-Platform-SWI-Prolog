% Generated Code Do Not Modify

jclass('JcNullInitUpdatePaintable', 'JcInitUpdatePaintable', [], [], ['SINGLETON' = null], 'org.allbinary.graphics.paint', class).

jmethod('JcNullInitUpdatePaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, [])),
        set(sf('JcNullInitUpdatePaintable', 'SINGLETON'), new('JcNullInitUpdatePaintable', []))]).

    
jmethod('JcNullInitUpdatePaintable', s, jnew, [],
    [ret(alloc('JcNullInitUpdatePaintable', jinit_JcNullInitUpdatePaintable, [], false))]).

jmethod('JcNullInitUpdatePaintable', i, jinit_JcNullInitUpdatePaintable, [],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, []))]).

    
jmethod('JcNullInitUpdatePaintable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullInitUpdatePaintable', 'SINGLETON'))]).

