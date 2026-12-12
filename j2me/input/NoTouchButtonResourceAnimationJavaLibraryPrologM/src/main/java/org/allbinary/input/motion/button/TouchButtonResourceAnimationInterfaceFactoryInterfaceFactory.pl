% Generated Code Do Not Modify

jclass('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jclinit, []))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jm_createFactory, [],
    [nop,
        ret(new('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', ["TouchButton Animations"]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', s, jnew, [l_name],
    [ret(alloc('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, [l_name], false))]).

jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jinit_JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, [l_name],
    [nop,
        do(nv(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcBaseResourceAnimationInterfaceFactoryInterfaceFactory, [l_name, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_init, [l_level],
    [nop,
        do(send(this, jm_initImageCache, [scall('JcImageCacheFactory', jm_getInstance, []), l_level]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_initImageCache, [l_imageCache, l_level],
    [nop,
        if(any([and(ne(l_imageCache, null), not(inst(l_imageCache, 'JcImageCache')))]), [ret(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_initImageCache, [l_imageCache, l_level]))], []),
        if(send(this, jm_isInitialized, []), [
            ret], []),
        do(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_init, [l_level]))]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isLoadingLevel, [l_level],
    [nop,
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        if(eq(l_level, send(fld(l_resourceLoadingLevelFactory, f_LOAD_TOUCH), jm_getLevel, [])), [
            ret(true)], [
            ret(sup(this, 'JcBaseResourceAnimationInterfaceFactoryInterfaceFactory', jm_isLoadingLevel, [l_level]))])]).

    
jmethod('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', i, jm_isFeature, [],
    [nop,
        if(not(send(scall('JcFeatures', jm_getInstance, []), jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)])), [
            ret(true)], [
            ret(false)])]).

