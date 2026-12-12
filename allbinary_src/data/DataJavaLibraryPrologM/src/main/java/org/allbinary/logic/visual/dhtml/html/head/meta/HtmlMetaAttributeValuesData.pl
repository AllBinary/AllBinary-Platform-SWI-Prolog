% Generated Code Do Not Modify

jclass('JcHtmlMetaAttributeValuesData', 'JObject', [], [f_ABSTRACT = null, f_DESCRIPTION = null, f_KEYWORDS = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetaAttributeValuesData', s, jclinit, [],
    [nop,
        set(sf('JcHtmlMetaAttributeValuesData', 'instance'), new('JcHtmlMetaAttributeValuesData', []))]).

    
jmethod('JcHtmlMetaAttributeValuesData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlMetaAttributeValuesData', 'instance'))]).

    
jmethod('JcHtmlMetaAttributeValuesData', s, jnew, [],
    [ret(alloc('JcHtmlMetaAttributeValuesData', jinit_JcHtmlMetaAttributeValuesData, [], false))]).

jmethod('JcHtmlMetaAttributeValuesData', i, jinit_JcHtmlMetaAttributeValuesData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ABSTRACT), "abstract"),
        set(fld(this, f_DESCRIPTION), "description"),
        set(fld(this, f_KEYWORDS), "keywords")]).

