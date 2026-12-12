% Generated Code Do Not Modify

jclass('JcAlphaBaseProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation.image', class).

jmethod('JcAlphaBaseProcessor', s, jclinit, [],
    [nop,
        set(sf('JcAlphaBaseProcessor', 'instance'), new('JcAlphaBaseProcessor', []))]).

jmethod('JcAlphaBaseProcessor', s, jnew, [],
    [ret(alloc('JcAlphaBaseProcessor', jinit_JcAlphaBaseProcessor, [], false))]).

jmethod('JcAlphaBaseProcessor', i, jinit_JcAlphaBaseProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAlphaBaseProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAlphaBaseProcessor', 'instance'))]).

    
jmethod('JcAlphaBaseProcessor', i, jm_setAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha],
    [nop]).

