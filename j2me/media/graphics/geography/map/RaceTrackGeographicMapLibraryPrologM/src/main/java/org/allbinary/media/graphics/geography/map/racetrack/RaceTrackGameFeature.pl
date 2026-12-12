% Generated Code Do Not Modify

jclass('JcRaceTrackGameFeature', 'JcGameFeature', [], [], ['MINI_MAP' = null, 'AUTO_FINISH_AI' = null], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcRaceTrackGameFeature', s, jclinit, [],
    [nop,
        do(scall('JcGameFeature', jclinit, [])),
        set(sf('JcRaceTrackGameFeature', 'MINI_MAP'), new('JcRaceTrackGameFeature', ["Mini Map"])),
        set(sf('JcRaceTrackGameFeature', 'AUTO_FINISH_AI'), new('JcRaceTrackGameFeature', ["Auto Finish AI"]))]).

    
jmethod('JcRaceTrackGameFeature', s, jnew, [l_name],
    [ret(alloc('JcRaceTrackGameFeature', jinit_JcRaceTrackGameFeature, [l_name], false))]).

jmethod('JcRaceTrackGameFeature', i, jinit_JcRaceTrackGameFeature, [l_name],
    [nop,
        do(nv(this, 'JcGameFeature', jinit_JcGameFeature, [l_name]))]).

