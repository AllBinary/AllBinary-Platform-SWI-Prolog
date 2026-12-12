% Generated Code Do Not Modify

jclass('JcTrueTypeFontUtil', 'JcTrueTypeFontUtilBase', [], [f_fontImage = null], ['instance' = null], 'org.allbinary.emulator.device', class).

jmethod('JcTrueTypeFontUtil', s, jclinit, [],
    [nop,
        do(scall('JcTrueTypeFontUtilBase', jclinit, [])),
        set(sf('JcTrueTypeFontUtil', 'instance'), new('JcTrueTypeFontUtil', []))]).

    
jmethod('JcTrueTypeFontUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrueTypeFontUtil', 'instance'))]).

    
jmethod('JcTrueTypeFontUtil', s, jnew, [],
    [ret(alloc('JcTrueTypeFontUtil', jinit_JcTrueTypeFontUtil, [], false))]).

jmethod('JcTrueTypeFontUtil', i, jinit_JcTrueTypeFontUtil, [],
    [nop,
        do(nv(this, 'JcTrueTypeFontUtilBase', jinit_JcTrueTypeFontUtilBase, [1])),
        set(fld(this, f_fontImage), sf('JcOpenGLESImage', 'NULL_OPENGL_IMAGE'))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getAsTextureSize, [l_textureSize],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getCellSize, [l_cellSize],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontBitmap, [l_filename, l_fontSize, l_cellSize, l_basicColor],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_saveFontAtlasAsFile, [],
    [nop]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontBitmapGL, [l_gl, l_filename, l_cellSize, l_basicColor],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcTrueTypeFontUtil', i, jm_getFontWidths, [l_filename, l_fontSize],
    [nop,
        throw(new('JcRuntimeException', []))]).

