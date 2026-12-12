% Generated Code Do Not Modify

jclass('JcHtmlMetaAttributesData', 'JObject', [], [f_NAME_VALUE = null, f_HTTP_EQUIV_VALUE = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetaAttributesData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlMetaAttributesData', 'instance'), new('JcHtmlMetaAttributesData', []))]).

    
jmethod('JcHtmlMetaAttributesData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlMetaAttributesData', 'instance'))]).

    
jmethod('JcHtmlMetaAttributesData', s, jnew, [],
    [ret(alloc('JcHtmlMetaAttributesData', jinit_JcHtmlMetaAttributesData, [], false))]).

jmethod('JcHtmlMetaAttributesData', i, jinit_JcHtmlMetaAttributesData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME_VALUE), "name"),
        set(fld(this, f_HTTP_EQUIV_VALUE), "http-equiv")]).

