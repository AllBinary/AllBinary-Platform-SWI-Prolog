% Generated Code Do Not Modify

jclass('JcImageJ2SERotationUtil', 'JObject', [], [f_imageUtil = null, f_imageJ2SEUtil = null, f_TWO_PIE = 0.0], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageJ2SERotationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageJ2SERotationUtil', 'instance'), new('JcImageJ2SERotationUtil', []))]).

    
jmethod('JcImageJ2SERotationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageJ2SERotationUtil', 'instance'))]).

    
jmethod('JcImageJ2SERotationUtil', s, jnew, [],
    [ret(alloc('JcImageJ2SERotationUtil', jinit_JcImageJ2SERotationUtil, [], false))]).

jmethod('JcImageJ2SERotationUtil', i, jinit_JcImageJ2SERotationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, [])),
        set(fld(this, f_imageJ2SEUtil), scall('JcImageJ2SEUtil', jm_getInstance, [])),
        set(fld(this, f_TWO_PIE), bin(d, mul, 2.0, sf('JcMath', 'PI')))]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_getRotatedImage, [l_bufferedImage, l_totalAngle],
    [nop,
        ret(send(this, jm_getRotatedImageRadians, [l_bufferedImage, bin(d, div, bin(d, mul, fld(this, f_TWO_PIE), conv(d, l_totalAngle)), 360.0)]))]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_getRotatedImageRadians, [l_bufferedImage, l_radians],
    [nop,
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_create, [send(l_bufferedImage, jm_getWidth, [null]), send(l_bufferedImage, jm_getHeight, [null])])),
        ret(send(this, jm_drawRotatedImageRadians, [l_bufferedImage, l_newBufferedImage, send(l_newBufferedImage, jm_createGraphics, []), l_radians]))]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_drawRotatedImageRadians, [l_bufferedImage, l_newBufferedImage, l_g, l_radians],
    [nop,
        do(send(l_g, jm_rotate, [l_radians, bin(i, div, send(l_newBufferedImage, jm_getWidth, [null]), 2), bin(i, div, send(l_newBufferedImage, jm_getHeight, [null]), 2)])),
        do(send(l_g, jm_drawImage, [l_bufferedImage, 0, 0, send(l_bufferedImage, jm_getWidth, [null]), send(l_bufferedImage, jm_getHeight, [null]), null])),
        do(send(l_g, jm_dispose, [])),
        ret(l_newBufferedImage)]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_rotateImage, [l_bufferedImage, l_newBufferedImage, l_totalAngle],
    [nop,
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        do(send(l_g, jm_setBackground, [fld(fld(this, f_imageJ2SEUtil), f_TRANSPARENT_COLOR)])),
        do(send(l_g, jm_clearRect, [0, 0, send(l_newBufferedImage, jm_getWidth, []), send(l_newBufferedImage, jm_getHeight, [])])),
        ret(send(this, jm_drawRotatedImageRadians, [l_bufferedImage, l_newBufferedImage, l_g, bin(d, div, bin(d, mul, fld(this, f_TWO_PIE), conv(d, l_totalAngle)), 360.0)]))]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_createRotatedImage, [l_bufferedImage, l_newBufferedImage, l_totalAngle],
    [nop,
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        ret(send(this, jm_drawRotatedImageRadians, [l_bufferedImage, l_newBufferedImage, l_g, bin(d, div, bin(d, mul, fld(this, f_TWO_PIE), conv(d, l_totalAngle)), 360.0)]))]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_getRotatedImages, [l_bufferedImage, l_numberOfFrames, l_totalAngle],
    [nop,
        local(l_bufferedImageArray, newarr([l_numberOfFrames], null)),
        local(l_arc, bin(d, div, bin(d, mul, fld(this, f_TWO_PIE), conv(d, l_totalAngle)), 360.0)),
        local(l_size, alen(l_bufferedImageArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_radians, bin(d, mul, bin(d, div, l_arc, conv(d, l_size)), conv(d, l_index))),
            set(idx(l_bufferedImageArray, l_index), send(this, jm_getRotatedImageRadians, [l_bufferedImage, l_radians]))]),
        ret(l_bufferedImageArray)]).

    
jmethod('JcImageJ2SERotationUtil', i, jm_createSpriteImage, [l_bufferedImageArray],
    [nop,
        local(l_columns, 9),
        local(l_rows, 0),
        local(l_size, alen(l_bufferedImageArray)),
        if(cmp(lt, l_size, l_columns), [
            set(l_columns, l_size)], []),
        set(l_rows, bin(i, div, l_size, l_columns)),
        if(ne(bin(i, rem, l_size, l_columns), 0), [
            do(pre(l_rows, i, 1))], []),
        local(l_firstBufferedImage, idx(l_bufferedImageArray, 0)),
        local(l_bufferedImage, send(fld(this, f_imageUtil), jm_create, [bin(i, mul, send(l_firstBufferedImage, jm_getWidth, [null]), l_columns), bin(i, mul, send(l_firstBufferedImage, jm_getHeight, [null]), l_rows)])),
        local(l_g, send(l_bufferedImage, jm_createGraphics, [])),
        local(l_columnIndex, 0),
        local(l_rowIndex, 0),
        local(l_nextBufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(and(ne(bin(i, div, l_index, 9), 0), eq(bin(i, rem, l_index, 9), 0)), [
                do(pre(l_rowIndex, i, 1)),
                set(l_columnIndex, 0)], []),
            set(l_nextBufferedImage, idx(l_bufferedImageArray, l_index)),
            do(send(l_g, jm_drawImage, [l_nextBufferedImage, bin(i, mul, send(l_nextBufferedImage, jm_getWidth, [null]), l_columnIndex), bin(i, mul, send(l_nextBufferedImage, jm_getHeight, [null]), l_rowIndex), send(l_nextBufferedImage, jm_getWidth, [null]), send(l_nextBufferedImage, jm_getHeight, [null]), null])),
            do(pre(l_columnIndex, i, 1))]),
        do(send(l_g, jm_dispose, [])),
        ret(l_bufferedImage)]).

