% Generated Code Do Not Modify

jclass('JcThemeData', 'JObject', [], [f_NAME = null, f_PATH = null, f_PREVIEW_IMAGE_NAME = null, f_PREVIEW_IMAGE_PATH = null], ['instance' = null], 'org.allbinary.logic.visual.theme', class).

jmethod('JcThemeData', s, jclinit, [],
    [nop,
        set(sf('JcThemeData', 'instance'), new('JcThemeData', []))]).

    
jmethod('JcThemeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThemeData', 'instance'))]).

    
jmethod('JcThemeData', s, jnew, [],
    [ret(alloc('JcThemeData', jinit_JcThemeData, [], false))]).

jmethod('JcThemeData', i, jinit_JcThemeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "THEME_NAME"),
        set(fld(this, f_PATH), "THEME_PATH"),
        set(fld(this, f_PREVIEW_IMAGE_NAME), "THEME_PREVIEW_IMAGE_NAME"),
        set(fld(this, f_PREVIEW_IMAGE_PATH), "THEME_PREVIEW_IMAGE_PATH")]).

