% Generated Code Do Not Modify

jclass('JcBasicColorUtilFactory', 'JObject', [], [], [], 'org.allbinary.graphics.color', class).

jmethod('JcBasicColorUtilFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasicColorUtilFactory', s, jnew, [],
    [ret(alloc('JcBasicColorUtilFactory', jinit_JcBasicColorUtilFactory, [], false))]).

jmethod('JcBasicColorUtilFactory', i, jinit_JcBasicColorUtilFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicColorUtilFactory', s, jm_getInstance, [],
    [nop,
        ret(scall('JcBasicColorUtil', jm_getInstance, []))]).

