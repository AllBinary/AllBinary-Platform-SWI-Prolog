% Generated Code Do Not Modify

jclass('JcAndroidImageUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcAndroidImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcAndroidImageUtil', 'instance'), new('JcAndroidImageUtil', []))]).

jmethod('JcAndroidImageUtil', s, jnew, [],
    [ret(alloc('JcAndroidImageUtil', jinit_JcAndroidImageUtil, [], false))]).

jmethod('JcAndroidImageUtil', i, jinit_JcAndroidImageUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAndroidImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidImageUtil', 'instance'))]).

    
jmethod('JcAndroidImageUtil', i, jm_paintBitmap, [l_bitmap, l_originalBitmap, l_paint],
    [nop,
        do(send(l_bitmap, jm_eraseColor, [sf('JcColor', 'TRANSPARENT')])),
        local(l_canvas, new('JcCanvas', [])),
        do(send(l_canvas, jm_setBitmap, [l_bitmap])),
        do(send(l_canvas, jm_drawBitmap, [l_originalBitmap, 0.0, 0.0, l_paint]))]).

    
jmethod('JcAndroidImageUtil', i, jm_paint, [l_image, l_originalImage, l_paint],
    [nop,
        local(l_androidImage, l_image),
        do(send(send(l_androidImage, jm_getBitmap, []), jm_eraseColor, [sf('JcColor', 'TRANSPARENT')])),
        local(l_canvas, send(l_androidImage, jm_getCanvas, [])),
        local(l_originalAndroidImage, l_originalImage),
        do(send(l_canvas, jm_drawBitmap, [send(l_originalAndroidImage, jm_getBitmap, []), 0.0, 0.0, l_paint]))]).

    
jmethod('JcAndroidImageUtil', i, jm_rotate, [l_image, l_originalImage, l_matrix, l_paint],
    [nop,
        local(l_androidImage, l_image),
        do(send(send(l_androidImage, jm_getBitmap, []), jm_eraseColor, [sf('JcColor', 'TRANSPARENT')])),
        local(l_canvas, send(l_androidImage, jm_getCanvas, [])),
        do(send(l_canvas, jm_concat, [l_matrix])),
        local(l_originalAndroidImage, l_originalImage),
        do(send(l_canvas, jm_drawBitmap, [send(l_originalAndroidImage, jm_getBitmap, []), 0.0, 0.0, l_paint]))]).

