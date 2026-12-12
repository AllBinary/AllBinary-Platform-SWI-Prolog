% Generated Code Do Not Modify

jclass('JcHtmlNameMathData', 'JObject', [], [f_EQUALS = null, f_PLUS = null, f_MINUS = null, f_DIVIDE = null, f_MULTIPLY = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.name', class).

jmethod('JcHtmlNameMathData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlNameMathData', 'instance'), new('JcHtmlNameMathData', []))]).

    
jmethod('JcHtmlNameMathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlNameMathData', 'instance'))]).

    
jmethod('JcHtmlNameMathData', s, jnew, [],
    [ret(alloc('JcHtmlNameMathData', jinit_JcHtmlNameMathData, [], false))]).

jmethod('JcHtmlNameMathData', i, jinit_JcHtmlNameMathData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EQUALS), "_EQUALS_"),
        set(fld(this, f_PLUS), "_PLUS_"),
        set(fld(this, f_MINUS), "_MINUS_"),
        set(fld(this, f_DIVIDE), "_DIVIDE_"),
        set(fld(this, f_MULTIPLY), "_MULTIPLY_")]).

