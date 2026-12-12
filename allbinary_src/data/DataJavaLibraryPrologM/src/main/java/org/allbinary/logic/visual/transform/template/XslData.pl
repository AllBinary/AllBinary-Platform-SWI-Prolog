% Generated Code Do Not Modify

jclass('JcXslData', 'JObject', [], [f_NAME = null, f_ROOT_IMPORT_URI = null], ['instance' = null], 'org.allbinary.logic.visual.transform.template', class).

jmethod('JcXslData', s, jclinit, [],
    [nop,
        set(sf('JcXslData', 'instance'), new('JcXslData', []))]).

    
jmethod('JcXslData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcXslData', 'instance'))]).

    
jmethod('JcXslData', s, jnew, [],
    [ret(alloc('JcXslData', jinit_JcXslData, [], false))]).

jmethod('JcXslData', i, jinit_JcXslData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "XSL_NAME"),
        set(fld(this, f_ROOT_IMPORT_URI), "ROOT_IMPORT_URI")]).

