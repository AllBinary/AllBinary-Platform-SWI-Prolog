% Generated Code Do Not Modify

jclass('JcMusicStrings', 'JObject', [], [f_SONG_EXTRA = null, f_LEFT_VOLUME = null, f_RIGHT_VOLUME = null], ['instance' = null], 'org.allbinary.media.audio.music', class).

jmethod('JcMusicStrings', s, jclinit, [],
    [nop,
        set(sf('JcMusicStrings', 'instance'), new('JcMusicStrings', []))]).

jmethod('JcMusicStrings', s, jnew, [],
    [ret(alloc('JcMusicStrings', jinit_JcMusicStrings, [], false))]).

jmethod('JcMusicStrings', i, jinit_JcMusicStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SONG_EXTRA), "SONG"),
        set(fld(this, f_LEFT_VOLUME), "LEFT_VOLUME"),
        set(fld(this, f_RIGHT_VOLUME), "RIGHT_VOLUME")]).

    
jmethod('JcMusicStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMusicStrings', 'instance'))]).

