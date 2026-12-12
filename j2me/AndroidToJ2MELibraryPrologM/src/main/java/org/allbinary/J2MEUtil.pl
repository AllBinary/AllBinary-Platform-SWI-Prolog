% Generated Code Do Not Modify

jclass('JcJ2MEUtil', 'JObject', [], [], [], 'org.allbinary', class).

jmethod('JcJ2MEUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcJ2MEUtil', s, jnew, [],
    [ret(alloc('JcJ2MEUtil', jinit_JcJ2MEUtil, [], false))]).

jmethod('JcJ2MEUtil', i, jinit_JcJ2MEUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcJ2MEUtil', s, jm_isJ2ME, [],
    [nop,
        ret(false)]).

    
jmethod('JcJ2MEUtil', s, jm_isJ2SE, [],
    [nop,
        ret(false)]).

    
jmethod('JcJ2MEUtil', s, jm_isHTML, [],
    [nop,
        ret(false)]).

