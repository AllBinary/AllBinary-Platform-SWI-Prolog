% Generated Code Do Not Modify

jclass('JcModifierBaseProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation.image', class).

jmethod('JcModifierBaseProcessor', s, jclinit, [],
    [nop,
        set(sf('JcModifierBaseProcessor', 'instance'), new('JcModifierBaseProcessor', []))]).

jmethod('JcModifierBaseProcessor', s, jnew, [],
    [ret(alloc('JcModifierBaseProcessor', jinit_JcModifierBaseProcessor, [], false))]).

jmethod('JcModifierBaseProcessor', i, jinit_JcModifierBaseProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcModifierBaseProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcModifierBaseProcessor', 'instance'))]).

    
jmethod('JcModifierBaseProcessor', i, jm_updateColor, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor],
    [nop]).

    
jmethod('JcModifierBaseProcessor', i, jm_updateAlpha, [l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha],
    [nop]).

