% Generated Code Do Not Modify

jclass('JcTerrainEvent', 'JcAllBinaryEventObject', [], [f_basicTerrainInfo = null], [], 'org.allbinary.game.terrain', class).

jmethod('JcTerrainEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcTerrainEvent', s, jnew, [l_basicTerrainInfo],
    [ret(alloc('JcTerrainEvent', jinit_JcTerrainEvent, [l_basicTerrainInfo], false))]).

jmethod('JcTerrainEvent', i, jinit_JcTerrainEvent, [l_basicTerrainInfo],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_basicTerrainInfo])),
        set(fld(this, f_basicTerrainInfo), sf('JcBasicTerrainInfo', 'NULL_BASIC_TERRAIN_INFO')),
        do(send(this, jm_setBasicTerrainInfo, [fld(this, f_basicTerrainInfo)]))]).

    
jmethod('JcTerrainEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("TerrainEvent: \\n")])),
        do(send(l_stringBuffer, jm_append, ["LayerInterface: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_basicTerrainInfo), jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcTerrainEvent', i, jm_getBasicTerrainInfo, [],
    [nop,
        ret(fld(this, f_basicTerrainInfo))]).

    
jmethod('JcTerrainEvent', i, jm_setBasicTerrainInfo, [l_basicTerrainInfo],
    [nop,
        set(fld(this, f_basicTerrainInfo), l_basicTerrainInfo)]).

    
jmethod('JcTerrainEvent', i, jm_setBasicTerrainInfoForCircularStaticPool, [l_basicTerrainInfo],
    [nop,
        set(fld(this, f_basicTerrainInfo), l_basicTerrainInfo)]).

