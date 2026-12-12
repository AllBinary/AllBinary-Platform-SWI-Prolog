% Generated Code Do Not Modify

jclass('JcScreenRelationalUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics.displayable', class).

jmethod('JcScreenRelationalUtil', s, jclinit, [],
    [nop,
        set(sf('JcScreenRelationalUtil', 'instance'), new('JcScreenRelationalUtil', []))]).

jmethod('JcScreenRelationalUtil', s, jnew, [],
    [ret(alloc('JcScreenRelationalUtil', jinit_JcScreenRelationalUtil, [], false))]).

jmethod('JcScreenRelationalUtil', i, jinit_JcScreenRelationalUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcScreenRelationalUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenRelationalUtil', 'instance'))]).

    
jmethod('JcScreenRelationalUtil', i, jm_getScaleImage, [l_image],
    [nop,
        ret(send(this, jm_getScaleWH, [send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, [])]))]).

    
jmethod('JcScreenRelationalUtil', i, jm_getScaleWH, [l_aWidth, l_aHeight],
    [nop,
        ret(send(this, jm_getScaleWHA, [l_aWidth, l_aHeight, 20]))]).

    
jmethod('JcScreenRelationalUtil', i, jm_getScaleWHA, [l_aWidth, l_aHeight, l_add],
    [nop,
        local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_last, send(l_displayInfoSingleton, jm_getLast, [])),
        local(l_width, conv(d, idx(l_last, fld(l_displayInfoSingleton, f_WIDTH)))),
        local(l_height, conv(d, idx(l_last, fld(l_displayInfoSingleton, f_HEIGHT)))),
        local(l_largestSize, l_width),
        if(cmp(lt, l_largestSize, l_height), [
            set(l_largestSize, l_height)], []),
        local(l_scale, bin(d, div, l_largestSize, conv(d, l_aWidth))),
        ret(l_scale)]).

    
jmethod('JcScreenRelationalUtil', i, jm_getScaledHeight, [l_aWidth, l_aHeight],
    [nop,
        ret(conv(i, bin(d, mul, send(this, jm_getScaleWH, [l_aWidth, l_aHeight]), conv(d, l_aHeight))))]).

    
jmethod('JcScreenRelationalUtil', i, jm_getScaledHeightAdd, [l_aWidth, l_aHeight, l_add],
    [nop,
        ret(conv(i, bin(d, mul, send(this, jm_getScaleWHA, [l_aWidth, l_aHeight, l_add]), conv(d, l_aHeight))))]).

