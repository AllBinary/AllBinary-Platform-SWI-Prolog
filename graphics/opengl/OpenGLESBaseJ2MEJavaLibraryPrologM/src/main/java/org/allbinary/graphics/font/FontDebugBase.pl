% Generated Code Do Not Modify

jclass('JcFontDebugBase', 'JObject', [], [f_SET_FONT = null], ['instanceBase' = null], 'org.allbinary.graphics.font', class).

jmethod('JcFontDebugBase', s, jclinit, [],
    [nop,
        set(sf('JcFontDebugBase', 'instanceBase'), new('JcFontDebugBase', []))]).

jmethod('JcFontDebugBase', s, jnew, [],
    [ret(alloc('JcFontDebugBase', jinit_JcFontDebugBase, [], false))]).

jmethod('JcFontDebugBase', i, jinit_JcFontDebugBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SET_FONT), "setFont")]).

    
jmethod('JcFontDebugBase', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFontDebugBase', 'instanceBase'))]).

    
jmethod('JcFontDebugBase', i, jm_debugMetrics, [l_currentFont, l_convertedTextSize, l_displayMetrics, l_stringBuffer],
    [nop]).

    
jmethod('JcFontDebugBase', i, jm_debugDpi, [l_densityDpi, l_stringBuffer],
    [nop]).

    
jmethod('JcFontDebugBase', i, jm_debugDimension, [l_currentFont, l_convertedTextSize, l_longestDimensionTotalPixels, l_stringBuffer],
    [nop]).

