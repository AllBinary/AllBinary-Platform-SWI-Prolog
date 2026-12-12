% Generated Code Do Not Modify

jclass('JcCustomMapGeneratorFactory', 'JcCustomMapGeneratorBaseFactory', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcCustomMapGeneratorFactory', s, jclinit, [],
    [nop,
        do(scall('JcCustomMapGeneratorBaseFactory', jclinit, []))]).

jmethod('JcCustomMapGeneratorFactory', s, jnew, [],
    [ret(alloc('JcCustomMapGeneratorFactory', jinit_JcCustomMapGeneratorFactory, [], false))]).

jmethod('JcCustomMapGeneratorFactory', i, jinit_JcCustomMapGeneratorFactory, [],
    [do(nv(this, 'JcCustomMapGeneratorBaseFactory', jinit_JcCustomMapGeneratorBaseFactory, []))]).

    
jmethod('JcCustomMapGeneratorFactory', i, jm_create, [l_raceTrackGeographicMap],
    [nop,
        if(any([and(ne(l_raceTrackGeographicMap, null), not(inst(l_raceTrackGeographicMap, 'JcRaceTrackGeographicMap')))]), [ret(sup(this, 'JcCustomMapGeneratorBaseFactory', jm_create, [l_raceTrackGeographicMap]))], []),
        ret(new('JcCustomMapGenerator', [l_raceTrackGeographicMap]))]).

