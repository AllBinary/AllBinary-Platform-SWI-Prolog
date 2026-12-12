% Generated Code Do Not Modify

jclass('JcNullAndroidCanvas', 'JObject', [], [], ['NULL_CANVAS' = null, 'NULL_MEDIA_PLAYER' = null], 'org.allbinary.android', class).

jmethod('JcNullAndroidCanvas', s, jclinit, [],
    [nop,
        set(sf('JcNullAndroidCanvas', 'NULL_CANVAS'), new('JcCanvas', [])),
        set(sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER'), new('JcMediaPlayer', []))]).

jmethod('JcNullAndroidCanvas', s, jnew, [],
    [ret(alloc('JcNullAndroidCanvas', jinit_JcNullAndroidCanvas, [], false))]).

jmethod('JcNullAndroidCanvas', i, jinit_JcNullAndroidCanvas, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

