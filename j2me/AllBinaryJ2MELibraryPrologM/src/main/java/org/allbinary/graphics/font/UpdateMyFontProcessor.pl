% Generated Code Do Not Modify

jclass('JcUpdateMyFontProcessor', 'JcMyFontProcessor', [], [f_updateMeasurementProcessor = null], [], 'org.allbinary.graphics.font', class).

jmethod('JcUpdateMyFontProcessor', s, jclinit, [],
    [nop,
        do(scall('JcMyFontProcessor', jclinit, []))]).

    
jmethod('JcUpdateMyFontProcessor', s, jnew, [l_keyValueDrawCharArray],
    [ret(alloc('JcUpdateMyFontProcessor', jinit_JcUpdateMyFontProcessor, [l_keyValueDrawCharArray], false))]).

jmethod('JcUpdateMyFontProcessor', i, jinit_JcUpdateMyFontProcessor, [l_keyValueDrawCharArray],
    [nop,
        do(nv(this, 'JcMyFontProcessor', jinit_JcMyFontProcessor, [])),
        set(fld(this, f_updateMeasurementProcessor), l_keyValueDrawCharArray)]).

    
jmethod('JcUpdateMyFontProcessor', i, jm_process, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMyFontProcessor', jm_process, [l_graphics]))], []),
        do(send(fld(this, f_updateMeasurementProcessor), jm_updateMeasurement, [l_graphics]))]).

