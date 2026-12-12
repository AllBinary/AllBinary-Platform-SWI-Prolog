% Generated Code Do Not Modify

jclass('JcFontFamilyView', 'JcCssPropertyView', [], [], [], 'org.allbinary.logic.visual.dhtml.style.css.property.font', class).

jmethod('JcFontFamilyView', s, jclinit, [],
    [nop,
        do(scall('JcCssPropertyView', jclinit, []))]).

    
jmethod('JcFontFamilyView', s, jnew, [],
    [ret(alloc('JcFontFamilyView', jinit_JcFontFamilyView, [], false))]).

jmethod('JcFontFamilyView', i, jinit_JcFontFamilyView, [],
    [nop,
        do(nv(this, 'JcCssPropertyView', jinit_JcCssPropertyView, [new('JcCssProperty', [fld(scall('JcFontFamilyData', jm_getInstance, []), f_VALUE)])]))]).

    
jmethod('JcFontFamilyView', s, jnew, [l_node],
    [ret(alloc('JcFontFamilyView', jinit_JcFontFamilyView, [l_node], false))]).

jmethod('JcFontFamilyView', i, jinit_JcFontFamilyView, [l_node],
    [nop,
        do(nv(this, 'JcCssPropertyView', jinit_JcCssPropertyView, [new('JcCssProperty', [l_node])]))]).

