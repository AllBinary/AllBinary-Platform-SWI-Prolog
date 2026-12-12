% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [f_imageSwtRotationUtil = null, f_features = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_imageSwtRotationUtil), scall('JcImageSwtRotationUtil', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, []))]).

    
jmethod('JcImageRotationUtil', i, jm_rotateImage, [l_originalImage, l_image, l_totalAngle],
    [nop,
        local(l_originalImage2, l_originalImage),
        if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            if(cmp(ge, send(l_image, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_image])),
                set(fld(fld(l_openGLESImage, f_openGLESImageProperties), f_angle), l_totalAngle),
                ret], [
                do(scall('JcPreLogUtil', jm_put, [cat(str(cat(str(cat(str("OpenGL but image is: "), str(l_image))), str(" type: "))), str(send(l_image, jm_getType, []))), this, "rotateImage"]))])], []),
        local(l_originalSwtImage, send(l_originalImage2, jm_getImage, [])),
        local(l_gc, null),
        local(l_copySwtImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_swtImage, l_image),
            set(l_copySwtImage, send(l_swtImage, jm_getImage, [])),
            set(l_gc, send(l_swtImage, jm_getGc, [])),
            do(send(fld(this, f_imageSwtRotationUtil), jm_rotateImage, [l_originalSwtImage, l_copySwtImage, l_gc, l_totalAngle]))], [
            do(scall('JcPreLogUtil', jm_put, [cat(str("No rotation for: "), str(send(l_image, jm_toString, []))), this, "rotateImage"]))])]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        ret(l_originalImage)]).

