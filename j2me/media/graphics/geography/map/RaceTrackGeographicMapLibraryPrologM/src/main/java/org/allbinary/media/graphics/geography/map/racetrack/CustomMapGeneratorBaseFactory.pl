% Generated Code Do Not Modify

jclass('JcCustomMapGeneratorBaseFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcCustomMapGeneratorBaseFactory', s, jclinit, [],
    [nop,
        set(sf('JcCustomMapGeneratorBaseFactory', 'instance'), new('JcCustomMapGeneratorBaseFactory', []))]).

    
jmethod('JcCustomMapGeneratorBaseFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCustomMapGeneratorBaseFactory', 'instance'))]).

    
jmethod('JcCustomMapGeneratorBaseFactory', s, jnew, [],
    [ret(alloc('JcCustomMapGeneratorBaseFactory', jinit_JcCustomMapGeneratorBaseFactory, [], false))]).

jmethod('JcCustomMapGeneratorBaseFactory', i, jinit_JcCustomMapGeneratorBaseFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomMapGeneratorBaseFactory', i, jm_create, [l_raceTrackGeographicMap],
    [nop,
        ret(new('JcCustomMapGeneratorBase', []))]).

