% Generated Code Do Not Modify

jclass('JcFileExtensionData', 'JObject', [], [f_DOT_JAVA_SOURCE = null, f_JAVA_SOURCE = null], ['instance' = null], 'org.allbinary.logic.java', class).

jmethod('JcFileExtensionData', s, jclinit, [],
    [nop,
        set(sf('JcFileExtensionData', 'instance'), new('JcFileExtensionData', []))]).

    
jmethod('JcFileExtensionData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFileExtensionData', 'instance'))]).

    
jmethod('JcFileExtensionData', s, jnew, [],
    [ret(alloc('JcFileExtensionData', jinit_JcFileExtensionData, [], false))]).

jmethod('JcFileExtensionData', i, jinit_JcFileExtensionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DOT_JAVA_SOURCE), ".java"),
        set(fld(this, f_JAVA_SOURCE), "java")]).

