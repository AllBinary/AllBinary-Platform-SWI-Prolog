% Generated Code Do Not Modify

jclass('JcCharacterSet', 'JObject', [], [], [], 'org.allbinary.logic.java.character', class).

jmethod('JcCharacterSet', s, jclinit, [],
    [nop]).

    
jmethod('JcCharacterSet', s, jnew, [],
    [ret(alloc('JcCharacterSet', jinit_JcCharacterSet, [], false))]).

jmethod('JcCharacterSet', i, jinit_JcCharacterSet, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCharacterSet', i, jm_toString, [],
    [nop,
        ret("Default Character Set: Empty Implementation")]).

