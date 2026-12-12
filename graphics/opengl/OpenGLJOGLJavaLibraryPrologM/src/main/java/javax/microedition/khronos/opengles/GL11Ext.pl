% Generated Code Do Not Modify

jclass('JcGL11Ext', 'JObject', ['JcGL'], [], ['GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES' = 0, 'GL_MATRIX_INDEX_ARRAY_OES' = 0, 'GL_MATRIX_INDEX_ARRAY_POINTER_OES' = 0, 'GL_MATRIX_INDEX_ARRAY_SIZE_OES' = 0, 'GL_MATRIX_INDEX_ARRAY_STRIDE_OES' = 0, 'GL_MATRIX_INDEX_ARRAY_TYPE_OES' = 0, 'GL_MATRIX_PALETTE_OES' = 0, 'GL_MAX_PALETTE_MATRICES_OES' = 0, 'GL_MAX_VERTEX_UNITS_OES' = 0, 'GL_TEXTURE_CROP_RECT_OES' = 0, 'GL_WEIGHT_ARRAY_BUFFER_BINDING_OES' = 0, 'GL_WEIGHT_ARRAY_OES' = 0, 'GL_WEIGHT_ARRAY_POINTER_OES' = 0, 'GL_WEIGHT_ARRAY_SIZE_OES' = 0, 'GL_WEIGHT_ARRAY_STRIDE_OES' = 0, 'GL_WEIGHT_ARRAY_TYPE_OES' = 0], 'javax.microedition.khronos.opengles', interface).

jmethod('JcGL11Ext', s, jclinit, [],
    [nop,
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES'), 35742),
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_OES'), 34884),
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_POINTER_OES'), 34889),
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_SIZE_OES'), 34886),
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_STRIDE_OES'), 34888),
        set(sf('JcGL11Ext', 'GL_MATRIX_INDEX_ARRAY_TYPE_OES'), 34887),
        set(sf('JcGL11Ext', 'GL_MATRIX_PALETTE_OES'), 34880),
        set(sf('JcGL11Ext', 'GL_MAX_PALETTE_MATRICES_OES'), 34882),
        set(sf('JcGL11Ext', 'GL_MAX_VERTEX_UNITS_OES'), 34468),
        set(sf('JcGL11Ext', 'GL_TEXTURE_CROP_RECT_OES'), 35741),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_BUFFER_BINDING_OES'), 34974),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_OES'), 34477),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_POINTER_OES'), 34476),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_SIZE_OES'), 34475),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_STRIDE_OES'), 34474),
        set(sf('JcGL11Ext', 'GL_WEIGHT_ARRAY_TYPE_OES'), 34473)]).

    
jmethod('JcGL11Ext', i, jm_glTexParameterfv, [l_target, l_pname, l_param, l_offset],
    [abstract('JcGL11Ext.glTexParameterfv')]).

    
jmethod('JcGL11Ext', i, jm_glCurrentPaletteMatrixOES, [l_matrixpaletteindex],
    [abstract('JcGL11Ext.glCurrentPaletteMatrixOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexfOES, [l_x, l_y, l_z, l_width, l_height],
    [abstract('JcGL11Ext.glDrawTexfOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexfvOES, [l_coords, l_offset],
    [abstract('JcGL11Ext.glDrawTexfvOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexfvOES, [l_coords],
    [abstract('JcGL11Ext.glDrawTexfvOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexiOES, [l_x, l_y, l_z, l_width, l_height],
    [abstract('JcGL11Ext.glDrawTexiOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexivOES, [l_coords, l_offset],
    [abstract('JcGL11Ext.glDrawTexivOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexivOES, [l_coords],
    [abstract('JcGL11Ext.glDrawTexivOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexsOES, [l_x, l_y, l_z, l_width, l_height],
    [abstract('JcGL11Ext.glDrawTexsOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexsvOES, [l_coords, l_offset],
    [abstract('JcGL11Ext.glDrawTexsvOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexsvOES, [l_coords],
    [abstract('JcGL11Ext.glDrawTexsvOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexxOES, [l_x, l_y, l_z, l_width, l_height],
    [abstract('JcGL11Ext.glDrawTexxOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexxvOES, [l_coords, l_offset],
    [abstract('JcGL11Ext.glDrawTexxvOES')]).

    
jmethod('JcGL11Ext', i, jm_glDrawTexxvOES, [l_coords],
    [abstract('JcGL11Ext.glDrawTexxvOES')]).

    
jmethod('JcGL11Ext', i, jm_glEnable, [l_cap],
    [abstract('JcGL11Ext.glEnable')]).

    
jmethod('JcGL11Ext', i, jm_glEnableClientState, [l_array],
    [abstract('JcGL11Ext.glEnableClientState')]).

    
jmethod('JcGL11Ext', i, jm_glLoadPaletteFromModelViewMatrixOES, [],
    [abstract('JcGL11Ext.glLoadPaletteFromModelViewMatrixOES')]).

    
jmethod('JcGL11Ext', i, jm_glMatrixIndexPointerOES, [l_size, l_type, l_stride, l_pointer],
    [ret(overload(this, [jm_glMatrixIndexPointerOES__1, jm_glMatrixIndexPointerOES__2], [['I', 'I', 'I', 'L:JcBuffer'], ['I', 'I', 'I', 'I']], [l_size, l_type, l_stride, l_pointer]))]).

jmethod('JcGL11Ext', i, jm_glMatrixIndexPointerOES__1, [l_size, l_type, l_stride, l_pointer],
    [abstract('JcGL11Ext.glMatrixIndexPointerOES')]).

    
jmethod('JcGL11Ext', i, jm_glMatrixIndexPointerOES__2, [l_size, l_type, l_stride, l_offset],
    [abstract('JcGL11Ext.glMatrixIndexPointerOES')]).

    
jmethod('JcGL11Ext', i, jm_glWeightPointerOES, [l_size, l_type, l_stride, l_pointer],
    [ret(overload(this, [jm_glWeightPointerOES__1, jm_glWeightPointerOES__2], [['I', 'I', 'I', 'L:JcBuffer'], ['I', 'I', 'I', 'I']], [l_size, l_type, l_stride, l_pointer]))]).

jmethod('JcGL11Ext', i, jm_glWeightPointerOES__1, [l_size, l_type, l_stride, l_pointer],
    [abstract('JcGL11Ext.glWeightPointerOES')]).

    
jmethod('JcGL11Ext', i, jm_glWeightPointerOES__2, [l_size, l_type, l_stride, l_offset],
    [abstract('JcGL11Ext.glWeightPointerOES')]).

