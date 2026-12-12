% Generated Code Do Not Modify

jclass('JcImageArrayRotationUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_TOTAL_ANGLE = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageArrayRotationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageArrayRotationUtil', 'instance'), new('JcImageArrayRotationUtil', []))]).

jmethod('JcImageArrayRotationUtil', s, jnew, [],
    [ret(alloc('JcImageArrayRotationUtil', jinit_JcImageArrayRotationUtil, [], false))]).

jmethod('JcImageArrayRotationUtil', i, jinit_JcImageArrayRotationUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_TOTAL_ANGLE), "totalAngle: ")]).

    
jmethod('JcImageArrayRotationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageArrayRotationUtil', 'instance'))]).

    
jmethod('JcImageArrayRotationUtil', i, jm_process, [l_imageProcessorInput, l_input, l_visitor],
    [nop,
        local(l_totalAngle, null),
        if(eq(l_input, fld(fld(this, f_commonStrings), f_UP)), [
            set(l_totalAngle, neg(i, 90))], [
            if(eq(l_input, fld(fld(this, f_commonStrings), f_DOWN)), [
            set(l_totalAngle, 90)], [
            set(l_totalAngle, scall('JcInteger', jm_valueOf, [l_input]))])]),
        local(l_generatedBufferedImage, null),
        local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_TOTAL_ANGLE)), str(l_totalAngle)), this, fld(fld(this, f_commonStrings), f_RUN)])),
            set(l_generatedBufferedImage, send(scall('JcImageJ2SERotationUtil', jm_getInstance, []), jm_getRotatedImage, [idx(l_bufferedImageArray, l_index), send(l_totalAngle, jm_intValue, [])])),
            do(send(l_visitor, jm_visit, [l_generatedBufferedImage, l_input, l_index]))])]).

