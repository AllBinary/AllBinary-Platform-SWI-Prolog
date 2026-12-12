% Generated Code Do Not Modify

jclass('JcLogDbInitInfo', 'JcDbInitInfo', [], [], ['INITFILE' = null], 'org.allbinary.business.init.db', class).

jmethod('JcLogDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, [])),
        set(sf('JcLogDbInitInfo', 'INITFILE'), "logdbinitdata.dat")]).

    
jmethod('JcLogDbInitInfo', s, jnew, [],
    [ret(alloc('JcLogDbInitInfo', jinit_JcLogDbInitInfo, [], false))]).

jmethod('JcLogDbInitInfo', i, jinit_JcLogDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcLogDbInitInfo', 'INITFILE'), true]))]).

    
jmethod('JcLogDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcLogDbInitInfo', jinit_JcLogDbInitInfo, [l_read], false))]).

jmethod('JcLogDbInitInfo', i, jinit_JcLogDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcLogDbInitInfo', 'INITFILE'), l_read]))]).

