% Generated Code Do Not Modify

jclass('JcHtmlInputData', 'JObject', [], [f_TEXT = null, f_RADIO = null, f_CHECKBOX = null, f_HIDDEN = null, f_IMAGE = null, f_PASSWORD = null, f_RESET = null, f_SUBMIT = null, f_TYPES = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.input', class).

jmethod('JcHtmlInputData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlInputData', 'instance'), new('JcHtmlInputData', []))]).

jmethod('JcHtmlInputData', s, jnew, [],
    [ret(alloc('JcHtmlInputData', jinit_JcHtmlInputData, [], false))]).

jmethod('JcHtmlInputData', i, jinit_JcHtmlInputData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TEXT), "text"),
        set(fld(this, f_RADIO), "radio"),
        set(fld(this, f_CHECKBOX), "checkbox"),
        set(fld(this, f_HIDDEN), "hidden"),
        set(fld(this, f_IMAGE), "image"),
        set(fld(this, f_PASSWORD), "password"),
        set(fld(this, f_RESET), "reset"),
        set(fld(this, f_SUBMIT), "submit"),
        set(fld(this, f_TYPES), arr([fld(this, f_TEXT), fld(this, f_RADIO), fld(this, f_CHECKBOX), fld(this, f_HIDDEN), fld(this, f_IMAGE), fld(this, f_PASSWORD), fld(this, f_RADIO), fld(this, f_RESET), fld(this, f_SUBMIT)]))]).

    
jmethod('JcHtmlInputData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlInputData', 'instance'))]).

