% Generated Code Do Not Modify

jclass('JcMusicService', 'JcBaseMusicService', [], [], [], 'org.allbinary.media.audio.music', class).

jmethod('JcMusicService', s, jclinit, [],
    [nop,
        do(scall('JcBaseMusicService', jclinit, []))]).

jmethod('JcMusicService', s, jnew, [],
    [ret(alloc('JcMusicService', jinit_JcMusicService, [], false))]).

jmethod('JcMusicService', i, jinit_JcMusicService, [],
    [do(nv(this, 'JcBaseMusicService', jinit_JcBaseMusicService, []))]).

