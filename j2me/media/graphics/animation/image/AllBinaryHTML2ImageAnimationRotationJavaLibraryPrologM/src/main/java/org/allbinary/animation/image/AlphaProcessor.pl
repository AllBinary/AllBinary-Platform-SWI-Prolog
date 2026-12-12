% Generated Code Do Not Modify

jclass('JcAlphaProcessor', 'JcAlphaBaseProcessor', [], [], ['instanceC' = null], 'org.allbinary.animation.image', class).

jmethod('JcAlphaProcessor', s, jclinit, [],
    [nop,
        do(scall('JcAlphaBaseProcessor', jclinit, [])),
        set(sf('JcAlphaProcessor', 'instanceC'), new('JcAlphaProcessor', []))]).

jmethod('JcAlphaProcessor', s, jnew, [],
    [ret(alloc('JcAlphaProcessor', jinit_JcAlphaProcessor, [], false))]).

jmethod('JcAlphaProcessor', i, jinit_JcAlphaProcessor, [],
    [do(nv(this, 'JcAlphaBaseProcessor', jinit_JcAlphaBaseProcessor, []))]).

    
jmethod('JcAlphaProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAlphaProcessor', 'instanceC'))]).

    
jmethod('JcAlphaProcessor', i, jm_setAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha],
    [nop,
        if(any([and(ne(l_imageModifierUtil, null), not(inst(l_imageModifierUtil, 'JcImageModifierUtil'))), and(ne(l_originalImage, null), not(inst(l_originalImage, 'JcImage'))), and(ne(l_imageToShow, null), not(inst(l_imageToShow, 'JcImage')))]), [ret(sup(this, 'JcAlphaBaseProcessor', jm_setAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha]))], []),
        do(send(l_imageModifierUtil, jm_setAlpha3, [l_imageToShow, l_alpha]))]).

