% Generated Code Do Not Modify

jclass('JcOpenGLESDeviceImageTranslate', 'JcOpenGLESImageTranslate', [], [f_translateX = 0.0, f_translateY = 0.0, f_translateX2 = 0.0, f_translateY2 = 0.0], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESDeviceImageTranslate', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLESImageTranslate', jclinit, []))]).

jmethod('JcOpenGLESDeviceImageTranslate', s, jnew, [],
    [ret(alloc('JcOpenGLESDeviceImageTranslate', jinit_JcOpenGLESDeviceImageTranslate, [], false))]).

jmethod('JcOpenGLESDeviceImageTranslate', i, jinit_JcOpenGLESDeviceImageTranslate, [],
    [do(nv(this, 'JcOpenGLESImageTranslate', jinit_JcOpenGLESImageTranslate, [])),
        set(fld(this, f_translateX), 0.0),
        set(fld(this, f_translateY), 0.0),
        set(fld(this, f_translateX2), 0.0),
        set(fld(this, f_translateY2), 0.0)]).

    
jmethod('JcOpenGLESDeviceImageTranslate', i, jm_translate, [l_gl, l_openGLESImage, l_x, l_y],
    [nop,
        if(any([and(ne(l_openGLESImage, null), not(inst(l_openGLESImage, 'JcOpenGLESImage')))]), [ret(sup(this, 'JcOpenGLESImageTranslate', jm_translate, [l_gl, l_openGLESImage, l_x, l_y]))], []),
        do(send(fld(l_openGLESImage, f_imageProcessor), jm_translate, [l_gl, bin(d, add, fld(this, f_translateX), bin(d, mul, fld(fld(l_openGLESImage, f_openGLESImageProperties), f_scaleX), l_x)), bin(d, add, fld(this, f_translateY), bin(d, mul, fld(fld(l_openGLESImage, f_openGLESImageProperties), f_scaleY), l_y))]))]).

    
jmethod('JcOpenGLESDeviceImageTranslate', i, jm_translate2, [l_gl, l_openGLESImage],
    [nop,
        if(any([and(ne(l_openGLESImage, null), not(inst(l_openGLESImage, 'JcOpenGLESImage')))]), [ret(sup(this, 'JcOpenGLESImageTranslate', jm_translate2, [l_gl, l_openGLESImage]))], []),
        do(send(fld(l_openGLESImage, f_imageProcessor), jm_translate, [l_gl, fld(this, f_translateX2), fld(this, f_translateY2)]))]).

