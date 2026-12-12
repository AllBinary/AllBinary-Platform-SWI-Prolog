% Generated Code Do Not Modify

jclass('JcGameFeatureCanvas', 'JcCanvas', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcGameFeatureCanvas', s, jclinit, [],
    [nop,
        do(scall('JcCanvas', jclinit, []))]).

    
jmethod('JcGameFeatureCanvas', s, jnew, [],
    [ret(alloc('JcGameFeatureCanvas', jinit_JcGameFeatureCanvas, [], false))]).

jmethod('JcGameFeatureCanvas', i, jinit_JcGameFeatureCanvas, [],
    [nop,
        do(nv(this, 'JcCanvas', jinit_JcCanvas, []))]).

    
jmethod('JcGameFeatureCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCanvas', jm_paint, [l_graphics]))], [])]).

