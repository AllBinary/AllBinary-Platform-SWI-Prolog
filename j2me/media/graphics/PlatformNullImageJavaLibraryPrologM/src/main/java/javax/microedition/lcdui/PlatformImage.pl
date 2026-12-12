% Generated Code Do Not Modify

jclass('JcPlatformImage', 'JObject', [], [], [], 'javax.microedition.lcdui', class).

jmethod('JcPlatformImage', s, jclinit, [],
    [nop]).

jmethod('JcPlatformImage', s, jnew, [],
    [ret(alloc('JcPlatformImage', jinit_JcPlatformImage, [], false))]).

jmethod('JcPlatformImage', i, jinit_JcPlatformImage, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPlatformImage', i, jm_getImage, [l_graphicsSurface2],
    [nop,
        ret(sf('JcNullImage', 'NULL_IMAGE'))]).

    
jmethod('JcPlatformImage', i, jm_getSurfaceWidth, [l_graphicsSurface2, l_width],
    [nop,
        ret(l_width)]).

    
jmethod('JcPlatformImage', i, jm_getSurfaceHeight, [l_graphicsSurface2, l_height],
    [nop,
        ret(l_height)]).

    
jmethod('JcPlatformImage', i, jm_getWidth, [l_image, l_width],
    [nop,
        ret(l_width)]).

    
jmethod('JcPlatformImage', i, jm_getHeight, [l_image, l_height],
    [nop,
        ret(l_height)]).

    
jmethod('JcPlatformImage', i, jm_getGraphics, [l_graphicsSurface, l_width, l_height, l_image],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPlatformImage', i, jm_drawImage, [l_image, l_x, l_y, l_anchor, l_g2, l_g],
    [nop]).

    
jmethod('JcPlatformImage', i, jm_drawRegion, [l_image, l_x_src, l_y_src, l_width, l_height, l_transform, l_x_dst, l_y_dst, l_anchor, l_g],
    [nop]).

    
jmethod('JcPlatformImage', i, jm_getRGB, [l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image],
    [nop]).

    
jmethod('JcPlatformImage', i, jm_setRGB, [l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image],
    [nop]).

    
jmethod('JcPlatformImage', i, jm_getData, [l_image],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY))]).

