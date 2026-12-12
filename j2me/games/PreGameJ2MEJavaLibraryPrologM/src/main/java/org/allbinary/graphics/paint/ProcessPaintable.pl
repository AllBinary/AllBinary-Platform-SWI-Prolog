% Generated Code Do Not Modify

jclass('JcProcessPaintable', 'JcPaintable', [], [], [], 'org.allbinary.graphics.paint', class).

jmethod('JcProcessPaintable', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

jmethod('JcProcessPaintable', s, jnew, [],
    [ret(alloc('JcProcessPaintable', jinit_JcProcessPaintable, [], false))]).

jmethod('JcProcessPaintable', i, jinit_JcProcessPaintable, [],
    [do(nv(this, 'JcPaintable', jinit_JcPaintable, []))]).

    
jmethod('JcProcessPaintable', i, jm_process, [],
    [nop]).

