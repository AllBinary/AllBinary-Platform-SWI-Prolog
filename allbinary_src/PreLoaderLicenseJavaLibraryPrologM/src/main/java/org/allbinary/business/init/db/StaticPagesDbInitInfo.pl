% Generated Code Do Not Modify

jclass('JcStaticPagesDbInitInfo', 'JcDbInitInfo', [], [], ['INITFILE' = null], 'org.allbinary.business.init.db', class).

jmethod('JcStaticPagesDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, [])),
        set(sf('JcStaticPagesDbInitInfo', 'INITFILE'), "staticpagesbinitdata.dat")]).

    
jmethod('JcStaticPagesDbInitInfo', s, jnew, [],
    [ret(alloc('JcStaticPagesDbInitInfo', jinit_JcStaticPagesDbInitInfo, [], false))]).

jmethod('JcStaticPagesDbInitInfo', i, jinit_JcStaticPagesDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcStaticPagesDbInitInfo', 'INITFILE'), true]))]).

    
jmethod('JcStaticPagesDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcStaticPagesDbInitInfo', jinit_JcStaticPagesDbInitInfo, [l_read], false))]).

jmethod('JcStaticPagesDbInitInfo', i, jinit_JcStaticPagesDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcStaticPagesDbInitInfo', 'INITFILE'), l_read]))]).

