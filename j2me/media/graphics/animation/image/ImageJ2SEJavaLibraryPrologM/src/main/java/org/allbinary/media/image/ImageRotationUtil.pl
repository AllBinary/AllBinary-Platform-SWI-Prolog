% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [f_imageJ2SERotationUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_imageJ2SERotationUtil), scall('JcImageJ2SERotationUtil', jm_getInstance, []))]).

    
jmethod('JcImageRotationUtil', i, jm_rotateImage, [l_originalImage, l_image, l_totalAngle],
    [nop,
        if(send(l_image, jm_isMutable, []), [
            local(l_j2seImage, l_image),
            local(l_newBufferedImage, send(l_j2seImage, jm_getImage, [])),
            local(l_originalAwtImage, null),
            if(send(l_originalImage, jm_isMutable, []), [
                local(l_originalJ2SEImage, l_originalImage),
                set(l_originalAwtImage, send(l_originalJ2SEImage, jm_getImage, []))], [
                local(l_originalJ2SEImage, l_originalImage),
                set(l_originalAwtImage, send(l_originalJ2SEImage, jm_getImage, []))]),
            do(send(fld(this, f_imageJ2SERotationUtil), jm_rotateImage, [l_originalAwtImage, l_newBufferedImage, l_totalAngle]))], [
            do(scall('JcPreLogUtil', jm_putOE, ["Not Mutable", this, "getRotatedImage", new('JcException', [])]))])]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_createImageWH, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
        if(send(l_image, jm_isMutable, []), [
            local(l_originalAwtImage, null),
            if(send(l_originalImage, jm_isMutable, []), [
                local(l_originalJ2SEImage, l_originalImage),
                set(l_originalAwtImage, send(l_originalJ2SEImage, jm_getImage, []))], [
                local(l_originalJ2SEImage, l_originalImage),
                set(l_originalAwtImage, send(l_originalJ2SEImage, jm_getImage, []))]),
            local(l_j2seImage, l_image),
            local(l_newBufferedImage, send(l_j2seImage, jm_getImage, [])),
            local(l_bufferedImage, send(fld(this, f_imageJ2SERotationUtil), jm_createRotatedImage, [l_originalAwtImage, l_newBufferedImage, l_rotationInDegrees])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

