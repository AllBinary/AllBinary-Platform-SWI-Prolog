% Generated Code Do Not Modify

jclass('JcABTextItem', 'JcAllBinaryCustomCustomItem', ['JcABCustomItemInterface'], [], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcABTextItem', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryCustomCustomItem', jclinit, []))]).

    
jmethod('JcABTextItem', s, jnew, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABTextItem', jinit_JcABTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABTextItem', i, jinit_JcABTextItem, [l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcAllBinaryCustomCustomItem', jinit_JcAllBinaryCustomCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor]))]).

    
jmethod('JcABTextItem', i, jm_keyPressed, [l_keyCode],
    [nop]).

    
jmethod('JcABTextItem', i, jm_paintUnselected, [l_graphics, l_x, l_y],
    [nop]).

    
jmethod('JcABTextItem', i, jm_getLabelStringComponent, [],
    [nop,
        ret(sf('JcABStringComponent', 'NULL_STRING_COMPONENT'))]).

    
jmethod('JcABTextItem', i, jm_getMinimumWidth, [],
    [nop,
        ret(sup(this, 'JcAllBinaryCustomCustomItem', jm_getMinimumWidth, []))]).

    
jmethod('JcABTextItem', i, jm_getMinimumHeight, [],
    [nop,
        ret(sup(this, 'JcAllBinaryCustomCustomItem', jm_getMinimumHeight, []))]).

    
jmethod('JcABTextItem', i, jm_getLabel, [],
    [nop,
        ret(sup(this, 'JcAllBinaryCustomCustomItem', jm_getLabel, []))]).

    
jmethod('JcABTextItem', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(sup(this, 'JcAllBinaryCustomCustomItem', jm_paintXY, [l_graphics, l_x, l_y]))]).

