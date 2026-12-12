% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [f_anchor = 0], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageRotationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageRotationUtil', 'instance'), new('JcImageRotationUtil', []))]).

    
jmethod('JcImageRotationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageRotationUtil', 'instance'))]).

    
jmethod('JcImageRotationUtil', s, jnew, [],
    [ret(alloc('JcImageRotationUtil', jinit_JcImageRotationUtil, [], false))]).

jmethod('JcImageRotationUtil', i, jinit_JcImageRotationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        ret(l_originalImage)]).

