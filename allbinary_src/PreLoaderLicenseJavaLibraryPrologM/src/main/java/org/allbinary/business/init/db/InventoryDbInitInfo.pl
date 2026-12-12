% Generated Code Do Not Modify

jclass('JcInventoryDbInitInfo', 'JcDbInitInfo', [], [], ['INITFILE' = null], 'org.allbinary.business.init.db', class).

jmethod('JcInventoryDbInitInfo', s, jclinit, [],
    [nop,
        do(scall('JcDbInitInfo', jclinit, [])),
        set(sf('JcInventoryDbInitInfo', 'INITFILE'), "inventorydbinitdata.dat")]).

    
jmethod('JcInventoryDbInitInfo', s, jnew, [],
    [ret(alloc('JcInventoryDbInitInfo', jinit_JcInventoryDbInitInfo, [], false))]).

jmethod('JcInventoryDbInitInfo', i, jinit_JcInventoryDbInitInfo, [],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcInventoryDbInitInfo', 'INITFILE'), true]))]).

    
jmethod('JcInventoryDbInitInfo', s, jnew, [l_read],
    [ret(alloc('JcInventoryDbInitInfo', jinit_JcInventoryDbInitInfo, [l_read], false))]).

jmethod('JcInventoryDbInitInfo', i, jinit_JcInventoryDbInitInfo, [l_read],
    [nop,
        do(nv(this, 'JcDbInitInfo', jinit_JcDbInitInfo, [sf('JcInventoryDbInitInfo', 'INITFILE'), l_read]))]).

