% Generated Code Do Not Modify

jclass('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', 'JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', jclinit, []))]).

    
jmethod('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', s, jnew, [],
    [ret(alloc('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', jinit_JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory, [], false))]).

jmethod('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', i, jinit_JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', jinit_JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, ["OpenGL TouchButton Animations"]))]).

    
jmethod('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', i, jm_init, [l_level],
    [nop,
        do(sup(this, 'JcTouchButtonResourceAnimationInterfaceFactoryInterfaceFactory', jm_initImageCache, [scall('JcOpenGLImageCacheFactory', jm_getInstance, []), l_level]))]).

    
jmethod('JcTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory', i, jm_isFeature, [],
    [nop,
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            ret(true)], [
            ret(false)])]).

