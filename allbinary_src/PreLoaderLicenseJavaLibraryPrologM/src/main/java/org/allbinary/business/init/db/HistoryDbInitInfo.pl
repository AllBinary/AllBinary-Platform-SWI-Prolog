% Generated Code Do Not Modify

jclass('JcHistoryDbInitInfo', 'JcDbInitInfo', [], [], ['INITFILE' = null], 'org.allbinary.business.init.db', class).

jmethod('JcHistoryDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, [])),
        set(sf('JcHistoryDbInitInfo', 'INITFILE'), "historydbinitdata.dat")]).

    
jmethod('JcHistoryDbInitInfo', s, jnew, [],
    [ret(alloc('JcHistoryDbInitInfo', jinit_JcHistoryDbInitInfo, [], false))]).

jmethod('JcHistoryDbInitInfo', i, jinit_JcHistoryDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcHistoryDbInitInfo', 'INITFILE'), true]))]).

    
jmethod('JcHistoryDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcHistoryDbInitInfo', jinit_JcHistoryDbInitInfo, [l_read], false))]).

jmethod('JcHistoryDbInitInfo', i, jinit_JcHistoryDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcHistoryDbInitInfo', 'INITFILE'), l_read]))]).

