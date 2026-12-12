% Generated Code Do Not Modify

jclass('JcChangeColorProcessor', 'JcModifierBaseProcessor', [], [], ['instanceC' = null], 'org.allbinary.animation.image', class).

jmethod('JcChangeColorProcessor', s, jclinit, [],
    [nop,
        do(scall('JcModifierBaseProcessor', jclinit, [])),
        set(sf('JcChangeColorProcessor', 'instanceC'), new('JcChangeColorProcessor', []))]).

jmethod('JcChangeColorProcessor', s, jnew, [],
    [ret(alloc('JcChangeColorProcessor', jinit_JcChangeColorProcessor, [], false))]).

jmethod('JcChangeColorProcessor', i, jinit_JcChangeColorProcessor, [],
    [do(nv(this, 'JcModifierBaseProcessor', jinit_JcModifierBaseProcessor, []))]).

    
jmethod('JcChangeColorProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcChangeColorProcessor', 'instanceC'))]).

    
jmethod('JcChangeColorProcessor', i, jm_updateColor, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor],
    [nop,
        if(any([and(ne(l_imageModifierUtil, null), not(inst(l_imageModifierUtil, 'JcImageModifierUtil'))), and(ne(l_originalImage, null), not(inst(l_originalImage, 'JcImage'))), and(ne(l_imageToShow, null), not(inst(l_imageToShow, 'JcImage'))), and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcModifierBaseProcessor', jm_updateColor, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor]))], []),
        do(send(l_imageModifierUtil, jm_changeColor, [l_originalImage, l_imageToShow, l_index, l_basicColor]))]).

