% Generated Code Do Not Modify

jclass('JcBodyData', 'JObject', [], [f_NAME = null, f_VIEWNAMEKEY = null, f_MIN = 0], ['instance' = null], 'org.allbinary.logic.visual.transform.template.customizer.bodies', class).

jmethod('JcBodyData', s, jclinit, [],
    [nop,
        set(sf('JcBodyData', 'instance'), new('JcBodyData', []))]).

    
jmethod('JcBodyData', s, jnew, [],
    [ret(alloc('JcBodyData', jinit_JcBodyData, [], false))]).

jmethod('JcBodyData', i, jinit_JcBodyData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "BODY_NAME"),
        set(fld(this, f_VIEWNAMEKEY), "Body"),
        set(fld(this, f_MIN), 0)]).

    
jmethod('JcBodyData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBodyData', 'instance'))]).

