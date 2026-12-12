% Generated Code Do Not Modify

jclass('JcHtmlTableData', 'JObject', [], [f_LEFT = null, f_RIGHT = null, f_NONE = null, f_TOP = null, f_BOTTOM = null, f_TOPBOT = null, f_SIDES = null, f_ALL = null, f_BORDERED = null, f_BASIC = null, f_ROWS = null, f_FRAMES = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.table', class).

jmethod('JcHtmlTableData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlTableData', 'instance'), new('JcHtmlTableData', []))]).

jmethod('JcHtmlTableData', s, jnew, [],
    [ret(alloc('JcHtmlTableData', jinit_JcHtmlTableData, [], false))]).

jmethod('JcHtmlTableData', i, jinit_JcHtmlTableData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LEFT), fld(scall('JcCommonStrings', jm_getInstance, []), f_LEFT)),
        set(fld(this, f_RIGHT), fld(scall('JcCommonStrings', jm_getInstance, []), f_RIGHT)),
        set(fld(this, f_NONE), "none"),
        set(fld(this, f_TOP), "top"),
        set(fld(this, f_BOTTOM), "bottom"),
        set(fld(this, f_TOPBOT), "topbot"),
        set(fld(this, f_SIDES), "sides"),
        set(fld(this, f_ALL), "all"),
        set(fld(this, f_BORDERED), "border"),
        set(fld(this, f_BASIC), "basic"),
        set(fld(this, f_ROWS), "rows"),
        set(fld(this, f_FRAMES), arr([fld(this, f_NONE), fld(this, f_TOP), fld(this, f_BOTTOM), fld(this, f_TOPBOT), fld(this, f_SIDES), fld(this, f_ALL), fld(this, f_BORDERED)]))]).

    
jmethod('JcHtmlTableData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlTableData', 'instance'))]).

