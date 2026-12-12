% Generated Code Do Not Modify

jclass('JcMidletIcon', 'JObject', [], [], ['RESOURCE' = null], 'org.allbinary.midlet', class).

jmethod('JcMidletIcon', s, jclinit, [],
    [nop,
        set(sf('JcMidletIcon', 'RESOURCE'), "icon")]).

jmethod('JcMidletIcon', s, jnew, [],
    [ret(alloc('JcMidletIcon', jinit_JcMidletIcon, [], false))]).

jmethod('JcMidletIcon', i, jinit_JcMidletIcon, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

