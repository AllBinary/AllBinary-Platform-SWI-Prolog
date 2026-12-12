% Generated Code Do Not Modify

jclass('JcScaleBaseProcessor', 'JObject', [], [], ['instance' = null], 'org.allbinary.animation.image', class).

jmethod('JcScaleBaseProcessor', s, jclinit, [],
    [nop,
        set(sf('JcScaleBaseProcessor', 'instance'), new('JcScaleBaseProcessor', []))]).

jmethod('JcScaleBaseProcessor', s, jnew, [],
    [ret(alloc('JcScaleBaseProcessor', jinit_JcScaleBaseProcessor, [], false))]).

jmethod('JcScaleBaseProcessor', i, jinit_JcScaleBaseProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScaleBaseProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScaleBaseProcessor', 'instance'))]).

    
jmethod('JcScaleBaseProcessor', i, jm_update, [l_originalImage, l_originalImageArray, l_imageToShowArray, l_index, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY],
    [nop]).

