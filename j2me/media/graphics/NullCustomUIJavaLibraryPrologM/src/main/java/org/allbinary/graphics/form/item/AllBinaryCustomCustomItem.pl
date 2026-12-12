% Generated Code Do Not Modify

jclass('JcAllBinaryCustomCustomItem', 'JcABCustomItem', ['JcUpdateMyFontInterface'], [f_updateMyFontProcessor = null, f_myFontProcessor = null], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcAllBinaryCustomCustomItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomItem', jclinit, []))]).

    
jmethod('JcAllBinaryCustomCustomItem', s, jnew, [l_label, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcAllBinaryCustomCustomItem', jinit_JcAllBinaryCustomCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcAllBinaryCustomCustomItem', i, jinit_JcAllBinaryCustomCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABCustomItem', jinit_JcABCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcAllBinaryCustomCustomItem', i, jm_updateMeasurement, [l_graphics],
    [nop]).

