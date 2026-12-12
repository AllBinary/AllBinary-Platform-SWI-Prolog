% Generated Code Do Not Modify

jclass('JcMESSAGES', 'JObject', [], [], ['CONTACTADMIN' = null], 'org.allbinary.globals', class).

jmethod('JcMESSAGES', s, jclinit, [],
    [nop,
        set(sf('JcMESSAGES', 'CONTACTADMIN'), "Please contact the administrator.")]).

    
jmethod('JcMESSAGES', s, jnew, [],
    [ret(alloc('JcMESSAGES', jinit_JcMESSAGES, [], false))]).

jmethod('JcMESSAGES', i, jinit_JcMESSAGES, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

