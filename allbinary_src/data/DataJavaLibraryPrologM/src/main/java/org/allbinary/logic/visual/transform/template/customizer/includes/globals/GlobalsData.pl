% Generated Code Do Not Modify

jclass('JcGlobalsData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.logic.visual.transform.template.customizer.includes.globals', class).

jmethod('JcGlobalsData', s, jclinit, [],
    [nop,
        set(sf('JcGlobalsData', 'NAME'), "GLOBALS_NAME")]).

    
jmethod('JcGlobalsData', s, jnew, [],
    [ret(alloc('JcGlobalsData', jinit_JcGlobalsData, [], false))]).

jmethod('JcGlobalsData', i, jinit_JcGlobalsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

