% Generated Code Do Not Modify

jclass('JcTransformInfoTemplateData', 'JObject', [], [f_UNCRYPTED_EXTENSION = null, f_ENCRYPTED_EXTENSION = null], ['instance' = null], 'org.allbinary.logic.visual.transform.info.template', class).

jmethod('JcTransformInfoTemplateData', s, jclinit, [],
    [nop,
        set(sf('JcTransformInfoTemplateData', 'instance'), new('JcTransformInfoTemplateData', []))]).

    
jmethod('JcTransformInfoTemplateData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTransformInfoTemplateData', 'instance'))]).

    
jmethod('JcTransformInfoTemplateData', s, jnew, [],
    [ret(alloc('JcTransformInfoTemplateData', jinit_JcTransformInfoTemplateData, [], false))]).

jmethod('JcTransformInfoTemplateData', i, jinit_JcTransformInfoTemplateData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_UNCRYPTED_EXTENSION), "xsl"),
        set(fld(this, f_ENCRYPTED_EXTENSION), "abv")]).

