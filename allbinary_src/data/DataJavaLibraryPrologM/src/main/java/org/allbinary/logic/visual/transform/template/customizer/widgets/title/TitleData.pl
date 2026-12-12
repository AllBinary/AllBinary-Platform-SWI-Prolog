% Generated Code Do Not Modify

jclass('JcTitleData', 'JObject', [], [f_NAME = null, f_TEXT = null, f_VIEWNAMEKEY = null, f_MAXLEN = 0], ['instance' = null], 'org.allbinary.logic.visual.transform.template.customizer.widgets.title', class).

jmethod('JcTitleData', s, jclinit, [],
    [nop,
        set(sf('JcTitleData', 'instance'), new('JcTitleData', []))]).

    
jmethod('JcTitleData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTitleData', 'instance'))]).

    
jmethod('JcTitleData', s, jnew, [],
    [ret(alloc('JcTitleData', jinit_JcTitleData, [], false))]).

jmethod('JcTitleData', i, jinit_JcTitleData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "TITLE_NAME"),
        set(fld(this, f_TEXT), "TITLE_TEXT"),
        set(fld(this, f_VIEWNAMEKEY), "Title"),
        set(fld(this, f_MAXLEN), 255)]).

