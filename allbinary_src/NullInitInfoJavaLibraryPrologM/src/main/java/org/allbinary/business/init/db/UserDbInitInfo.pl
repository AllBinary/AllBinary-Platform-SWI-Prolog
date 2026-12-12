% Generated Code Do Not Modify

jclass('JcUserDbInitInfo', 'JcDbInitInfo', [], [], [], 'org.allbinary.business.init.db', class).

jmethod('JcUserDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, []))]).

    
jmethod('JcUserDbInitInfo', s, jnew, [],
    [ret(alloc('JcUserDbInitInfo', jinit_JcUserDbInitInfo, [], false))]).

jmethod('JcUserDbInitInfo', i, jinit_JcUserDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [null, false]))]).

    
jmethod('JcUserDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcUserDbInitInfo', jinit_JcUserDbInitInfo, [l_read], false))]).

jmethod('JcUserDbInitInfo', i, jinit_JcUserDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [null, false]))]).

