% Generated Code Do Not Modify

jclass('JcHeadingData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.logic.visual.transform.template.customizer.hedges.heading', class).

jmethod('JcHeadingData', s, jclinit, [],
    [nop,
        set(sf('JcHeadingData', 'NAME'), "HEADER_NAME")]).

    
jmethod('JcHeadingData', s, jnew, [],
    [ret(alloc('JcHeadingData', jinit_JcHeadingData, [], false))]).

jmethod('JcHeadingData', i, jinit_JcHeadingData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

