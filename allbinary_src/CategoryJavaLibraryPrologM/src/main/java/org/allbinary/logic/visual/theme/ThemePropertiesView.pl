% Generated Code Do Not Modify

jclass('JcThemePropertiesView', 'JObject', ['JcDomNodeInterface'], [f_themeInterface = null], [], 'org.allbinary.logic.visual.theme', class).

jmethod('JcThemePropertiesView', s, jclinit, [],
    [nop]).

    
jmethod('JcThemePropertiesView', s, jnew, [l_themeInterface],
    [ret(alloc('JcThemePropertiesView', jinit_JcThemePropertiesView, [l_themeInterface], false))]).

jmethod('JcThemePropertiesView', i, jinit_JcThemePropertiesView, [l_themeInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_themeInterface), l_themeInterface)]).

    
jmethod('JcThemePropertiesView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcThemeData', jm_getInstance, []), f_NAME), send(fld(this, f_themeInterface), jm_toHashMap, [])])),
        ret(l_node)]).

