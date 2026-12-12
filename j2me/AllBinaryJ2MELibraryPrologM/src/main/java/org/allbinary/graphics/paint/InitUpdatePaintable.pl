% Generated Code Do Not Modify

jclass('JcInitUpdatePaintable', 'JcPaintable', ['JcInitUpdatePaintableInterface'], [], [], 'org.allbinary.graphics.paint', class).

jmethod('JcInitUpdatePaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcInitUpdatePaintable', s, jnew, [],
    [ret(alloc('JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [], false))]).

jmethod('JcInitUpdatePaintable', i, jinit_JcInitUpdatePaintable, [],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, []))]).

    
jmethod('JcInitUpdatePaintable', i, jm_init, [],
    [nop]).

    
jmethod('JcInitUpdatePaintable', i, jm_update, [],
    [nop]).

