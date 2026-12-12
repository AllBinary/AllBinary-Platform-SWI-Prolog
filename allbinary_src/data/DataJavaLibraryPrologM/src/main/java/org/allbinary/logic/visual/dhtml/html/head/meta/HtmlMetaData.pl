% Generated Code Do Not Modify

jclass('JcHtmlMetaData', 'JObject', [], [f_NAME = null, f_LABEL = null, f_VALUE = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetaData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlMetaData', 'instance'), new('JcHtmlMetaData', []))]).

    
jmethod('JcHtmlMetaData', s, jnew, [],
    [ret(alloc('JcHtmlMetaData', jinit_JcHtmlMetaData, [], false))]).

jmethod('JcHtmlMetaData', i, jinit_JcHtmlMetaData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "HTMLMETA_NAME"),
        set(fld(this, f_LABEL), "HTMLMETA_LABEL"),
        set(fld(this, f_VALUE), "meta")]).

    
jmethod('JcHtmlMetaData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlMetaData', 'instance'))]).

