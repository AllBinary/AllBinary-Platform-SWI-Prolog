% Generated Code Do Not Modify

jclass('JcFontFamilyData', 'JObject', [], [f_NAME = null, f_VALUE = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.style.css.property.font', class).

jmethod('JcFontFamilyData', s, jclinit, [],
    [nop,
        set(sf('JcFontFamilyData', 'instance'), new('JcFontFamilyData', []))]).

    
jmethod('JcFontFamilyData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFontFamilyData', 'instance'))]).

    
jmethod('JcFontFamilyData', s, jnew, [],
    [ret(alloc('JcFontFamilyData', jinit_JcFontFamilyData, [], false))]).

jmethod('JcFontFamilyData', i, jinit_JcFontFamilyData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "FONT_FAMILY_NAME"),
        set(fld(this, f_VALUE), "font-family")]).

