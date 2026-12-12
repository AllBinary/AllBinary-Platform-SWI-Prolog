% Generated Code Do Not Modify

jclass('JcHtmlMetaAttributeDataFactory', 'JObject', [], [f_NAME = null, f_HTTP_EQUIV = null, f_CONTENT = null], ['instance' = null], 'org.allbinary.logic.visual.dhtml.html.head.meta', class).

jmethod('JcHtmlMetaAttributeDataFactory', s, jclinit, [],
    [nop,
        set(sf('JcHtmlMetaAttributeDataFactory', 'instance'), new('JcHtmlMetaAttributeDataFactory', []))]).

    
jmethod('JcHtmlMetaAttributeDataFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHtmlMetaAttributeDataFactory', 'instance'))]).

    
jmethod('JcHtmlMetaAttributeDataFactory', s, jnew, [],
    [ret(alloc('JcHtmlMetaAttributeDataFactory', jinit_JcHtmlMetaAttributeDataFactory, [], false))]).

jmethod('JcHtmlMetaAttributeDataFactory', i, jinit_JcHtmlMetaAttributeDataFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), new('JcHtmlMetaAttributeData', [0, "HTMLMETA_ATTRIBUTE_NAME"])),
        set(fld(this, f_HTTP_EQUIV), new('JcHtmlMetaAttributeData', [1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV"])),
        set(fld(this, f_CONTENT), new('JcHtmlMetaAttributeData', [2, "HTMLMETA_ATTRIBUTE_CONTENT"]))]).

