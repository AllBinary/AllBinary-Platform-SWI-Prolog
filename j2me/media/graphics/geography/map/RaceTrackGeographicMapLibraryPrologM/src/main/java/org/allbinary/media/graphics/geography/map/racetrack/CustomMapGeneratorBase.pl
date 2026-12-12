% Generated Code Do Not Modify

jclass('JcCustomMapGeneratorBase', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcCustomMapGeneratorBase', s, jclinit, [],
    [nop]).

jmethod('JcCustomMapGeneratorBase', s, jnew, [],
    [ret(alloc('JcCustomMapGeneratorBase', jinit_JcCustomMapGeneratorBase, [], false))]).

jmethod('JcCustomMapGeneratorBase', i, jinit_JcCustomMapGeneratorBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomMapGeneratorBase', i, jm_copyMapIntoCustomMap, [],
    [nop]).

    
jmethod('JcCustomMapGeneratorBase', i, jm_getCustomMapArray, [],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY))]).

    
jmethod('JcCustomMapGeneratorBase', i, jm_getCustomType, [l_column, l_row, l_currentType],
    [nop,
        ret(neg(i, 1))]).

