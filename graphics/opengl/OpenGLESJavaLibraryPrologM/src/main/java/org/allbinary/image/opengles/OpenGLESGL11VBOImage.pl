% Generated Code Do Not Modify

jclass('JcOpenGLESGL11VBOImage', 'JcOpenGLESImage', [], [f_glUtil = null, f_textureVertexFloatBuffer = null, f_regionRectangleFloatArray = null, f_regionRectangleVertexFloatBuffer = null, f_regionTextureRectangleFloatArray = null, f_regionTextureVertexFloatBuffer = null], [], 'org.allbinary.image.opengles', class).

jmethod('JcOpenGLESGL11VBOImage', s, jclinit, [],
    [nop,
        do(scall('JcOpenGLESImage', jclinit, []))]).

    
jmethod('JcOpenGLESGL11VBOImage', s, jnew, [l_image, l_bitmapFactory, l_textureFactory],
    [ret(alloc('JcOpenGLESGL11VBOImage', jinit_JcOpenGLESGL11VBOImage, [l_image, l_bitmapFactory, l_textureFactory], false))]).

jmethod('JcOpenGLESGL11VBOImage', i, jinit_JcOpenGLESGL11VBOImage, [l_image, l_bitmapFactory, l_textureFactory],
    [nop,
        do(nv(this, 'JcOpenGLESImage', jinit_JcOpenGLESImage, [l_image, l_bitmapFactory, l_textureFactory])),
        set(fld(this, f_glUtil), scall('JcGLUtil', jm_getInstance, [])),
        set(fld(this, f_textureVertexFloatBuffer), send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 2)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, [])),
        set(fld(this, f_regionRectangleFloatArray), arr([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0])),
        set(fld(this, f_regionRectangleVertexFloatBuffer), send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 3)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, [])),
        set(fld(this, f_regionTextureRectangleFloatArray), newarr([8], 0.0)),
        set(fld(this, f_regionTextureVertexFloatBuffer), send(send(scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, bin(i, mul, 4, 4), 2)]), jm_order, [scall('JcByteOrder', jm_nativeOrder, [])]), jm_asFloatBuffer, [])),
        do(send(this, jm_initVertices, [])),
        do(send(fld(this, f_regionRectangleVertexFloatBuffer), jm_put, [scall('JcFloatBuffer', jm_wrap, [fld(this, f_regionRectangleFloatArray)])])),
        do(send(fld(this, f_regionTextureVertexFloatBuffer), jm_put, [scall('JcFloatBuffer', jm_wrap, [fld(this, f_regionTextureRectangleFloatArray)])]))]).

    
jmethod('JcOpenGLESGL11VBOImage', i, jm_initVertices, [],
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

    
jmethod('JcOpenGLESGL11VBOImage', i, jm_set, [l_gl],
    [nop,
        local(l_gl10, l_gl),
        if(sup(this, 'JcOpenGLESImage', jm_initTexture, [l_gl10]), [
            do(send(fld(this, f_textureFactory), jm_load, [l_gl10, sf('JcGL10', 'GL_TEXTURE_2D'), 0, this, 0, true])),
            do(send(l_gl10, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
            do(send(scall('JcOpenGLLogUtil', jm_getInstance, []), jm_logError, [l_gl10, this]))], [])]).

    
jmethod('JcOpenGLESGL11VBOImage', i, jm_drawRegion, [l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z],
    [nop,
        set(idx(fld(this, f_regionRectangleFloatArray), 0), conv(d, l_x)),
        set(idx(fld(this, f_regionRectangleFloatArray), 7), conv(d, bin(i, sub, l_viewHeight, l_y))),
        set(idx(fld(this, f_regionRectangleFloatArray), 1), bin(d, sub, idx(fld(this, f_regionRectangleFloatArray), 7), l_height)),
        set(idx(fld(this, f_regionRectangleFloatArray), 3), bin(d, add, conv(d, l_x), l_width)),
        set(idx(fld(this, f_regionRectangleFloatArray), 4), idx(fld(this, f_regionRectangleFloatArray), 1)),
        set(idx(fld(this, f_regionRectangleFloatArray), 6), conv(d, l_x)),
        set(idx(fld(this, f_regionRectangleFloatArray), 9), idx(fld(this, f_regionRectangleFloatArray), 3)),
        set(idx(fld(this, f_regionRectangleFloatArray), 10), idx(fld(this, f_regionRectangleFloatArray), 7)),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 0), bin(d, div, l_x_src, conv(d, send(this, jm_getWidth, [])))),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 1), bin(d, div, bin(d, add, l_y_src, l_height), conv(d, send(this, jm_getHeight, [])))),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 2), bin(d, div, bin(d, add, l_x_src, l_width), conv(d, send(this, jm_getWidth, [])))),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 3), idx(fld(this, f_regionTextureRectangleFloatArray), 1)),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 4), idx(fld(this, f_regionTextureRectangleFloatArray), 0)),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 5), bin(d, div, l_y_src, conv(d, send(this, jm_getHeight, [])))),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 6), idx(fld(this, f_regionTextureRectangleFloatArray), 2)),
        set(idx(fld(this, f_regionTextureRectangleFloatArray), 7), idx(fld(this, f_regionTextureRectangleFloatArray), 5)),
        do(send(fld(this, f_glUtil), jm_position, [fld(this, f_regionRectangleVertexFloatBuffer), 0])),
        do(send(l_gl, jm_glVertexPointer, [3, sf('JcGL10', 'GL_FLOAT'), 0, fld(this, f_regionRectangleVertexFloatBuffer)])),
        do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
        do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
        do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(this, f_openGLESImageProperties), f_textureID)])),
        do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
        do(send(fld(this, f_glUtil), jm_position, [fld(this, f_regionTextureVertexFloatBuffer), 0])),
        do(send(l_gl, jm_glTexCoordPointer, [2, sf('JcGL10', 'GL_FLOAT'), 0, fld(this, f_regionTextureVertexFloatBuffer)])),
        do(send(l_gl, jm_glDrawArrays, [sf('JcGL10', 'GL_TRIANGLE_STRIP'), 0, 4])),
        do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
        do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
        do(send(l_gl, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')]))]).

    
jmethod('JcOpenGLESGL11VBOImage', i, jm_draw, [l_gl, l_x, l_y, l_z],
    [nop,
        set(idx(fld(this, f_regionRectangleFloatArray), 0), conv(d, l_x)),
        set(idx(fld(this, f_regionRectangleFloatArray), 7), conv(d, bin(i, sub, send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastHeight, []), l_y))),
        set(idx(fld(this, f_regionRectangleFloatArray), 1), bin(d, sub, idx(fld(this, f_regionRectangleFloatArray), 7), conv(d, send(this, jm_getHeight, [])))),
        set(idx(fld(this, f_regionRectangleFloatArray), 3), conv(d, bin(i, add, l_x, send(this, jm_getWidth, [])))),
        set(idx(fld(this, f_regionRectangleFloatArray), 4), idx(fld(this, f_regionRectangleFloatArray), 1)),
        set(idx(fld(this, f_regionRectangleFloatArray), 6), conv(d, l_x)),
        set(idx(fld(this, f_regionRectangleFloatArray), 9), idx(fld(this, f_regionRectangleFloatArray), 3)),
        set(idx(fld(this, f_regionRectangleFloatArray), 10), idx(fld(this, f_regionRectangleFloatArray), 7)),
        do(send(fld(this, f_glUtil), jm_position, [fld(this, f_regionRectangleVertexFloatBuffer), 0])),
        do(send(l_gl, jm_glVertexPointer, [3, sf('JcGL10', 'GL_FLOAT'), 0, fld(this, f_regionRectangleVertexFloatBuffer)])),
        do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
        do(send(l_gl, jm_glEnable, [sf('JcGL10', 'GL_TEXTURE_2D')])),
        do(send(l_gl, jm_glBindTexture, [sf('JcGL10', 'GL_TEXTURE_2D'), fld(fld(this, f_openGLESImageProperties), f_textureID)])),
        do(send(l_gl, jm_glEnableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
        do(send(fld(this, f_glUtil), jm_position, [fld(this, f_textureVertexFloatBuffer), 0])),
        do(send(l_gl, jm_glTexCoordPointer, [2, sf('JcGL10', 'GL_FLOAT'), 0, fld(this, f_textureVertexFloatBuffer)])),
        do(send(l_gl, jm_glDrawArrays, [sf('JcGL10', 'GL_TRIANGLE_STRIP'), 0, 4])),
        do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_VERTEX_ARRAY')])),
        do(send(l_gl, jm_glDisableClientState, [sf('JcGL10', 'GL_TEXTURE_COORD_ARRAY')])),
        do(send(l_gl, jm_glDisable, [sf('JcGL10', 'GL_TEXTURE_2D')]))]).

