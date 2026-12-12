% Generated Code Do Not Modify

jclass('JcUserDbInitInfo', 'JcDbInitInfo', [], [], ['INITFILE' = null], 'org.allbinary.business.init.db', class).

jmethod('JcUserDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, [])),
        set(sf('JcUserDbInitInfo', 'INITFILE'), "userdbinitdata.dat")]).

    
jmethod('JcUserDbInitInfo', s, jnew, [],
    [ret(alloc('JcUserDbInitInfo', jinit_JcUserDbInitInfo, [], false))]).

jmethod('JcUserDbInitInfo', i, jinit_JcUserDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcUserDbInitInfo', 'INITFILE'), true]))]).

    
jmethod('JcUserDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcUserDbInitInfo', jinit_JcUserDbInitInfo, [l_read], false))]).

jmethod('JcUserDbInitInfo', i, jinit_JcUserDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcUserDbInitInfo', 'INITFILE'), l_read]))]).

