% Generated Code Do Not Modify

jclass('JcThemesData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.theme', class).

jmethod('JcThemesData', s, jclinit, [],
    [nop,
        set(sf('JcThemesData', 'instance'), new('JcThemesData', []))]).

    
jmethod('JcThemesData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThemesData', 'instance'))]).

    
jmethod('JcThemesData', s, jnew, [],
    [ret(alloc('JcThemesData', jinit_JcThemesData, [], false))]).

jmethod('JcThemesData', i, jinit_JcThemesData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "THEMES_NAME")]).

