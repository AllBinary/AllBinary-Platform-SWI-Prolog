% Generated Code Do Not Modify

jclass('JcMusicManagerFactory', 'JObject', [], [], [], 'org.allbinary.media.audio.music', class).

jmethod('JcMusicManagerFactory', s, jclinit, [],
    [nop]).

jmethod('JcMusicManagerFactory', s, jnew, [],
    [ret(alloc('JcMusicManagerFactory', jinit_JcMusicManagerFactory, [], false))]).

jmethod('JcMusicManagerFactory', i, jinit_JcMusicManagerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMusicManagerFactory', s, jm_createMusicManager, [l_soundList],
    [nop,
        ret(new('JcMusicManager', [cls('JcMusicService'), l_soundList]))]).

