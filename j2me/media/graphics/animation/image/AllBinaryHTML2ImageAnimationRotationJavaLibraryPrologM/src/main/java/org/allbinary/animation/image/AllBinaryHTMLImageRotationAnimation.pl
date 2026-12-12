% Generated Code Do Not Modify

jclass('JcAllBinaryHTMLImageRotationAnimation', 'JcImageBaseRotationAnimation', [], [f_imageRotationUtil = null, f_imageModifierUtil = null, f_originalImage = null, f_twoImages = null, f_canvasSurfaceArray = null, f_imageToShow = null, f_bufferedImageIndex = 0, f_alphaProcessor = null], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryHTMLImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcAllBinaryHTMLImageRotationAnimation', jinit_JcAllBinaryHTMLImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jinit_JcAllBinaryHTMLImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        set(fld(this, f_imageRotationUtil), scall('JcImageRotationUtil', jm_getInstance, [])),
        set(fld(this, f_imageModifierUtil), scall('JcImageModifierUtil', jm_getInstanceOrCreate, [])),
        set(fld(this, f_twoImages), newarr([2], null)),
        set(fld(this, f_canvasSurfaceArray), newarr([2], null)),
        set(fld(this, f_alphaProcessor), scall('JcAlphaBaseProcessor', jm_getInstance, [])),
        set(fld(this, f_originalImage), l_originalImage),
        set(fld(this, f_imageToShow), l_image),
        set(idx(fld(this, f_twoImages), 0), l_image),
        set(idx(fld(this, f_twoImages), 1), send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImage, [l_image])),
        set(idx(fld(this, f_canvasSurfaceArray), 0), send(this, jm_getCanvasSurface, [idx(fld(this, f_twoImages), 0)])),
        set(idx(fld(this, f_canvasSurfaceArray), 1), send(this, jm_getCanvasSurface, [idx(fld(this, f_twoImages), 1)]))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_getCanvasSurface, [l_image],
    [nop,
        local(l_htmlImage, l_image),
        local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
        local(l_playN, scall('JcPlayN', jm_getInstance, [])),
        local(l_htmlGraphics, send(l_playN, jm_graphics, [])),
        local(l_canvas, send(l_htmlGraphics, jm_get, [l_canvasImage])),
        do(send(l_canvas, jm_translate, [bin(i, div, send(fld(this, f_originalImage), jm_getWidth, []), 2), bin(i, div, send(fld(this, f_originalImage), jm_getHeight, []), 2)])),
        ret(l_canvas)]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setAlpha, [l_alpha])),
        if(l_changed, [
            set(fld(this, f_alphaProcessor), scall('JcAlphaProcessor', jm_getInstance, [])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_nextRotation, [])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_previousRotation, [])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_updateImage, [],
    [nop,
        local(l_canvasSurface, idx(fld(this, f_canvasSurfaceArray), fld(this, f_bufferedImageIndex))),
        do(send(l_canvasSurface, jm_save, [])),
        do(send(fld(this, f_imageRotationUtil), jm_rotateImageCanvasSurfaceClear, [fld(this, f_originalImage), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), l_canvasSurface, bin(i, add, conv(i, send(fld(this, f_angleInfo), jm_getAngle, [])), 90)])),
        do(send(fld(this, f_alphaProcessor), jm_setAlpha, [fld(this, f_imageModifierUtil), fld(this, f_originalImage), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex)), fld(this, f_alphaP)])),
        do(send(fld(this, f_imageRotationUtil), jm_drawImage, [fld(this, f_originalImage), fld(this, f_imageToShow), l_canvasSurface])),
        do(send(l_canvasSurface, jm_restore, [])),
        do(send(this, jm_swap, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcImageBaseRotationAnimation', jm_setFrame, [l_index])),
        do(send(this, jm_updateImage, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_swap, [],
    [nop,
        set(fld(this, f_imageToShow), idx(fld(this, f_twoImages), fld(this, f_bufferedImageIndex))),
        if(eq(fld(this, f_bufferedImageIndex), 0), [
            set(fld(this, f_bufferedImageIndex), 1)], [
            set(fld(this, f_bufferedImageIndex), 0)])]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageBaseRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawImage, [fld(this, f_imageToShow), l_x, l_y, fld(this, f_anchor)]))]).

