% Generated Code Do Not Modify

jclass('JcFilePathData', 'JObject', [], [f_SEPARATORCHAR = 0, f_PATH_START = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcFilePathData', s, jclinit, [],
    [nop,
        set(sf('JcFilePathData', 'instance'), new('JcFilePathData', []))]).

    
jmethod('JcFilePathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFilePathData', 'instance'))]).

    
jmethod('JcFilePathData', s, jnew, [],
    [ret(alloc('JcFilePathData', jinit_JcFilePathData, [], false))]).

jmethod('JcFilePathData', i, jinit_JcFilePathData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SEPARATORCHAR), sf('JcFile', 'separatorChar')),
        set(fld(this, f_PATH_START), sf('JcFile', 'separator')),
        if(eq(sf('JcFile', 'separatorChar'), 92), [
            set(fld(this, f_PATH_START), cat(str(sf('JcFile', 'separator')), str(sf('JcFile', 'separator'))))], [])]).

