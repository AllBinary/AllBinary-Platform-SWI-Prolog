% Generated Code Do Not Modify

jclass('JcOpenGLESGL10Image', 'JcOpenGLESImage', [], [f_textureVertexFloatBuffer = null, f_realOpenGLESImageDraw = null, f_openGLESImageDraw = null], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL10Image', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLESImage', jclinit, []))]).

    
jmethod('JcOpenGLESGL10Image', s, jnew, [l_image, l_bitmapFactory, l_textureFactory],
    [ret(alloc('JcOpenGLESGL10Image', jinit_JcOpenGLESGL10Image, [l_image, l_bitmapFactory, l_textureFactory], false))]).

jmethod('JcOpenGLESGL10Image', i, jinit_JcOpenGLESGL10Image, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        do(nv(this, 'JcOpenGLESImage', jinit_JcOpenGLESImage, [l_image, l_bitmapFactory, l_textureFactory])),
        set(fld(this, f_textureVertexFloatBuffer), send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 2)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, [])),
        set(fld(this, f_realOpenGLESImageDraw), anon(1, 'JcAnon_org_allbinary_image_opengles_OpenGLESGL10Image_1', 'JcOpenGLESImageDraw', [], [m(jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z], [nop,
            local(l_imageWidth, send(this, jm_getWidth, [])),
            local(l_imageHeight, send(this, jm_getHeight, [])),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 7), conv(d, l_viewHeight)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 1), bin(i, sub, idx(fld(ja(1), f_regionRectangleFloatArray), 7), l_height)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 3), l_width),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 4), idx(fld(ja(1), f_regionRectangleFloatArray), 1)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 9), idx(fld(ja(1), f_regionRectangleFloatArray), 3)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 10), idx(fld(ja(1), f_regionRectangleFloatArray), 7)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 0), bin(i, div, l_x_src, l_imageWidth)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 1), bin(i, div, bin(i, add, l_y_src, l_height), l_imageHeight)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 2), bin(i, div, bin(i, add, l_x_src, l_width), l_imageWidth)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 3), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 1)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 4), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 0)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 5), bin(i, div, l_y_src, l_imageHeight)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 6), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 2)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 7), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 5)),
            local(l_u_center, bin(d, div, bin(i, add, idx(fld(ja(1), f_regionTextureRectangleFloatArray), 0), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 2)), 2.0)),
            local(l_v_center, bin(d, div, bin(i, add, idx(fld(ja(1), f_regionTextureRectangleFloatArray), 5), idx(fld(ja(1), f_regionTextureRectangleFloatArray), 1)), 2.0)),
            do(send(fld(ja(1), f_glUtil), jm_rotateUVs, [fld(ja(1), f_regionTextureRectangleFloatArray), conv(d, neg(i, fld(fld(ja(1), f_openGLESImageProperties), f_angle))), l_u_center, l_v_center])),
            do(send(l_gl, jm_glPushMatrix, [])),
            local(l_imageProcessor, fld(this, f_imageProcessor)),
            do(send(fld(this, f_openGLESImageTranslate), jm_translate, [l_gl, this, conv(d, l_x), conv(d, neg(i, l_y))])),
            do(send(l_imageProcessor, jm_scale, [l_gl, fld(fld(ja(1), f_openGLESImageProperties), f_scaleX), fld(fld(ja(1), f_openGLESImageProperties), f_scaleY)])),
            do(send(l_imageProcessor, jm_colorMask, [l_gl, fld(fld(ja(1), f_openGLESImageProperties), f_redf), fld(fld(ja(1), f_openGLESImageProperties), f_greenf), fld(fld(ja(1), f_openGLESImageProperties), f_bluef), fld(fld(ja(1), f_openGLESImageProperties), f_alphaf)])),
            do(send(fld(this, f_openGLESImageTranslate), jm_translate2, [l_gl, this])),
            do(send(fld(ja(1), f_regionRectangleVertexFloatBuffer), jm_put, [fld(ja(1), f_regionRectangleFloatArray)])),
            do(send(fld(ja(1), f_glUtil), jm_position, [fld(ja(1), f_regionRectangleVertexFloatBuffer), 0])),
            do(send(l_gl, jm_glVertexPointer, [3, sf('JcGL10', 'GL_FLOAT'), 0, fld(ja(1), f_regionRectangleVertexFloatBuffer)])),
            do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
            do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(ja(1), f_openGLESImageProperties), f_textureID)])),
            do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
            do(send(fld(ja(1), f_regionTextureVertexFloatBuffer), jm_put, [fld(ja(1), f_regionTextureRectangleFloatArray)])),
            do(send(fld(ja(1), f_glUtil), jm_position, [fld(ja(1), f_regionTextureVertexFloatBuffer), 0])),
            do(send(l_gl, jm_glTexCoordPointer, [2, sf('JcGL10', 'GL_FLOAT'), 0, fld(ja(1), f_regionTextureVertexFloatBuffer)])),
            do(send(l_gl, jm_glDrawArrays, [sf('JcGL10', 'GL_TRIANGLE_STRIP'), 0, 4])),
            do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
            do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
            do(send(l_gl, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(l_gl, jm_glPopMatrix, []))]), m(jm_draw, [l_gl, l_x, l_y, l_z], [nop,
            local(l_width, send(this, jm_getWidth, [])),
            local(l_height, send(this, jm_getHeight, [])),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 7), conv(d, send(fld(ja(1), f_displayInfoSingleton), jm_getLastHeight, []))),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 1), bin(i, sub, idx(fld(ja(1), f_regionRectangleFloatArray), 7), l_height)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 3), conv(d, l_width)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 4), idx(fld(ja(1), f_regionRectangleFloatArray), 1)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 9), idx(fld(ja(1), f_regionRectangleFloatArray), 3)),
            set(idx(fld(ja(1), f_regionRectangleFloatArray), 10), idx(fld(ja(1), f_regionRectangleFloatArray), 7)),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 0), 0.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 1), 1.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 2), 1.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 3), 1.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 4), 0.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 5), 0.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 6), 1.0),
            set(idx(fld(ja(1), f_regionTextureRectangleFloatArray), 7), 0.0),
            do(send(l_gl, jm_glPushMatrix, [])),
            do(send(fld(this, f_openGLESImageTranslate), jm_translate, [l_gl, this, conv(d, l_x), conv(d, neg(i, l_y))])),
            local(l_imageProcessor, fld(this, f_imageProcessor)),
            do(send(l_imageProcessor, jm_scale, [l_gl, fld(fld(ja(1), f_openGLESImageProperties), f_scaleX), fld(fld(ja(1), f_openGLESImageProperties), f_scaleY)])),
            do(send(l_imageProcessor, jm_colorMask, [l_gl, fld(fld(ja(1), f_openGLESImageProperties), f_redf), fld(fld(ja(1), f_openGLESImageProperties), f_greenf), fld(fld(ja(1), f_openGLESImageProperties), f_bluef), fld(fld(ja(1), f_openGLESImageProperties), f_alphaf)])),
            do(send(fld(this, f_openGLESImageTranslate), jm_translate2, [l_gl, this])),
            do(send(fld(ja(1), f_regionRectangleVertexFloatBuffer), jm_put, [fld(ja(1), f_regionRectangleFloatArray)])),
            do(send(fld(ja(1), f_glUtil), jm_position, [fld(ja(1), f_regionRectangleVertexFloatBuffer), 0])),
            do(send(l_gl, jm_glVertexPointer, [3, sf('JcGL10', 'GL_FLOAT'), 0, fld(ja(1), f_regionRectangleVertexFloatBuffer)])),
            do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
            do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(ja(1), f_openGLESImageProperties), f_textureID)])),
            do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
            do(send(fld(ja(1), f_glUtil), jm_rotateUVs, [fld(ja(1), f_regionTextureRectangleFloatArray), conv(d, neg(i, fld(fld(ja(1), f_openGLESImageProperties), f_angle))), 0.5, 0.5])),
            do(send(fld(ja(1), f_glUtil), jm_position, [fld(ja(1), f_textureVertexFloatBuffer), 0])),
            do(send(fld(ja(1), f_textureVertexFloatBuffer), jm_put, [fld(ja(1), f_regionTextureRectangleFloatArray)])),
            do(send(fld(ja(1), f_glUtil), jm_position, [fld(ja(1), f_textureVertexFloatBuffer), 0])),
            do(send(l_gl, jm_glTexCoordPointer, [2, sf('JcGL10', 'GL_FLOAT'), 0, fld(ja(1), f_textureVertexFloatBuffer)])),
            do(send(l_gl, jm_glDrawArrays, [sf('JcGL10', 'GL_TRIANGLE_STRIP'), 0, 4])),
            do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
            do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
            do(send(l_gl, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(l_gl, jm_glPopMatrix, []))])], [f_glUtil = scall('JcGLUtil', jm_getInstance, []), f_displayInfoSingleton = scall('JcDisplayInfoSingleton', jm_getInstance, []), f_textureVertexFloatBuffer = fld(ja(1), f_textureVertexFloatBuffer), f_regionTextureRectangleFloatArray = newarr([8], 0.0), f_regionTextureVertexFloatBuffer = send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 2)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, []), f_regionRectangleFloatArray = arr([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]), f_regionRectangleVertexFloatBuffer = send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 3)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, []), f_openGLESImageProperties = fld(ja(1), f_openGLESImageProperties)])),
        set(fld(this, f_openGLESImageDraw), scall('JcOpenGLESImageDraw', jm_getInstance, [])),
        do(send(this, jm_initVertices, []))]).

    
jmethod('JcOpenGLESGL10Image', i, jm_initVertices, [],
    [nop,
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [0.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [1.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [1.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [1.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [0.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [0.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [1.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_put, [0.0])),
        do(send(fld(this, f_textureVertexFloatBuffer), jm_rewind, []))]).

    
jmethod('JcOpenGLESGL10Image', i, jm_set, [l_gl],
    [nop,
        local(l_gl10, l_gl),
        if(sup(this, 'JcOpenGLESImage', jm_initTexture, [l_gl10]), [
            do(send(fld(this, f_textureFactory), jm_load, [l_gl10, sf('JcGL10', 'GL_TEXTURE_2D'), 0, this, 0, true])),
            do(send(l_gl10, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            set(fld(this, f_openGLESImageDraw), fld(this, f_realOpenGLESImageDraw)),
            do(send(scall('JcOpenGLLogUtil', jm_getInstance, []), jm_logError, [l_gl10, this]))], [])]).

    
jmethod('JcOpenGLESGL10Image', i, jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_openGLESImageDraw), jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z]))]).

    
jmethod('JcOpenGLESGL10Image', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_openGLESImageDraw), jm_draw, [l_gl, l_x, l_y, l_z]))]).

jclass('JcAnon_org_allbinary_image_opengles_OpenGLESGL10Image_1', 'JcOpenGLESImageDraw', [], [jcap = [], f_glUtil = null, f_displayInfoSingleton = null, f_textureVertexFloatBuffer = null, f_regionTextureRectangleFloatArray = null, f_regionTextureVertexFloatBuffer = null, f_regionRectangleFloatArray = null, f_regionRectangleVertexFloatBuffer = null, f_openGLESImageProperties = null], [], 'org.allbinary.image.opengles', anonymous).

