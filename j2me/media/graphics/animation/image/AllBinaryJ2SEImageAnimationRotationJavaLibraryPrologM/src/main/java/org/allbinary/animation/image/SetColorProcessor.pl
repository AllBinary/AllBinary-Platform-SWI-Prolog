% Generated Code Do Not Modify

jclass('JcSetColorProcessor', 'JcModifierBaseProcessor', [], [], ['instanceC' = null], 'org.allbinary.animation.image', class).

jmethod('JcSetColorProcessor', s, jclinit, [],
    [nop,
        do(scall('JcModifierBaseProcessor', jclinit, [])),
        set(sf('JcSetColorProcessor', 'instanceC'), new('JcSetColorProcessor', []))]).

jmethod('JcSetColorProcessor', s, jnew, [],
    [ret(alloc('JcSetColorProcessor', jinit_JcSetColorProcessor, [], false))]).

jmethod('JcSetColorProcessor', i, jinit_JcSetColorProcessor, [],
    [do(nv(this, 'JcModifierBaseProcessor', jinit_JcModifierBaseProcessor, []))]).

    
jmethod('JcSetColorProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSetColorProcessor', 'instanceC'))]).

    
jmethod('JcSetColorProcessor', i, jm_updateColor, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor],
    [nop,
        if(any([and(ne(l_imageModifierUtil, null), not(inst(l_imageModifierUtil, 'JcImageModifierUtil'))), and(ne(l_originalImage, null), not(inst(l_originalImage, 'JcImage'))), and(ne(l_imageToShow, null), not(inst(l_imageToShow, 'JcImage'))), and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcModifierBaseProcessor', jm_updateColor, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor]))], []),
        do(send(l_imageModifierUtil, jm_setColor, [l_originalImage, l_imageToShow, l_index, l_basicColor]))]).

