% Generated Code Do Not Modify

jclass('JcAlphaProcessor', 'JcModifierBaseProcessor', [], [], ['instanceC' = null], 'org.allbinary.animation.image', class).

jmethod('JcAlphaProcessor', s, jclinit, [],
    [nop,
        do(scall('JcModifierBaseProcessor', jclinit, [])),
        set(sf('JcAlphaProcessor', 'instanceC'), new('JcAlphaProcessor', []))]).

jmethod('JcAlphaProcessor', s, jnew, [],
    [ret(alloc('JcAlphaProcessor', jinit_JcAlphaProcessor, [], false))]).

jmethod('JcAlphaProcessor', i, jinit_JcAlphaProcessor, [],
    [do(nv(this, 'JcModifierBaseProcessor', jinit_JcModifierBaseProcessor, []))]).

    
jmethod('JcAlphaProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAlphaProcessor', 'instanceC'))]).

    
jmethod('JcAlphaProcessor', i, jm_updateAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha],
    [nop,
        if(any([and(ne(l_imageModifierUtil, null), not(inst(l_imageModifierUtil, 'JcImageModifierUtil'))), and(ne(l_originalImage, null), not(inst(l_originalImage, 'JcImage'))), and(ne(l_imageToShow, null), not(inst(l_imageToShow, 'JcImage')))]), [ret(sup(this, 'JcModifierBaseProcessor', jm_updateAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha]))], []),
        do(send(l_imageModifierUtil, jm_setAlpha, [l_originalImage, l_imageToShow, l_index, l_alpha]))]).

