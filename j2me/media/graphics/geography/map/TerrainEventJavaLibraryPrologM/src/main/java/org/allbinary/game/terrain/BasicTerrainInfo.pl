% Generated Code Do Not Modify

jclass('JcBasicTerrainInfo', 'JObject', [], [f_angle = null], ['NULL_BASIC_TERRAIN_INFO' = null], 'org.allbinary.game.terrain', class).

jmethod('JcBasicTerrainInfo', s, jclinit, [],
    [nop,
        set(sf('JcBasicTerrainInfo', 'NULL_BASIC_TERRAIN_INFO'), new('JcBasicTerrainInfo', [fld(scall('JcAngleFactory', jm_getInstance, []), f_NOT_ANGLE)]))]).

    
jmethod('JcBasicTerrainInfo', s, jnew, [l_angle],
    [ret(alloc('JcBasicTerrainInfo', jinit_JcBasicTerrainInfo, [l_angle], false))]).

jmethod('JcBasicTerrainInfo', i, jinit_JcBasicTerrainInfo, [l_angle],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_angle), l_angle)]).

    
jmethod('JcBasicTerrainInfo', i, jm_getAngle, [],
    [nop,
        ret(fld(this, f_angle))]).

    
jmethod('JcBasicTerrainInfo', i, jm_setAngle, [l_angle],
    [nop,
        set(fld(this, f_angle), l_angle)]).

