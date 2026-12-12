% Generated Code Do Not Modify

jclass('JcHtmlMetasData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetasData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlMetasData', 'instance'), new('JcHtmlMetasData', []))]).

    
jmethod('JcHtmlMetasData', s, jnew, [],
    [ret(alloc('JcHtmlMetasData', jinit_JcHtmlMetasData, [], false))]).

jmethod('JcHtmlMetasData', i, jinit_JcHtmlMetasData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "HTMLMETAS_NAME")]).

    
jmethod('JcHtmlMetasData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlMetasData', 'instance'))]).

