% Generated Code Do Not Modify

jclass('JcSwtOpenGLESImageBridge', 'JObject', [], [], [], 'org.allbinary.media.image', class).

jmethod('JcSwtOpenGLESImageBridge', s, jclinit, [],
    [nop]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jnew, [],
    [ret(alloc('JcSwtOpenGLESImageBridge', jinit_JcSwtOpenGLESImageBridge, [], false))]).

jmethod('JcSwtOpenGLESImageBridge', i, jinit_JcSwtOpenGLESImageBridge, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jm_addImage, [l_util, l_image],
    [nop,
        ret(send(l_util, jm_addImage, [l_image]))]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jm_isCustomScaling, [l_util, l_image],
    [nop,
        ret(send(l_util, jm_isCustomScaling, [l_image]))]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jm_getOpenGLESImage, [l_image],
    [nop,
        ret(l_image)]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jm_getBitmapImage, [l_image],
    [nop,
        ret(send(fld(l_image, f_openGLBitmap), jm_getImage, []))]).

    
jmethod('JcSwtOpenGLESImageBridge', s, jm_asImage, [l_image],
    [nop,
        ret(l_image)]).

