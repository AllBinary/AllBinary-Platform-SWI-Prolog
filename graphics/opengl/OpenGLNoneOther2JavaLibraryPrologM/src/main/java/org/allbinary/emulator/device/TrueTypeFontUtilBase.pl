% Generated Code Do Not Modify

jclass('JcTrueTypeFontUtilBase', 'JObject', [], [], [], 'org.allbinary.emulator.device', class).

jmethod('JcTrueTypeFontUtilBase', s, jclinit, [],
    [nop]).

    
jmethod('JcTrueTypeFontUtilBase', s, jnew, [l_scale],
    [ret(alloc('JcTrueTypeFontUtilBase', jinit_JcTrueTypeFontUtilBase, [l_scale], false))]).

jmethod('JcTrueTypeFontUtilBase', i, jinit_JcTrueTypeFontUtilBase, [l_scale],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTrueTypeFontUtilBase', i, jm_getAsTextureSize, [l_textureSize],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcTrueTypeFontUtilBase', i, jm_getCellSize, [l_cellSize],
    [nop,
        ret(neg(i, 1))]).

