% Generated Code Do Not Modify

jclass('JcBasicDirectionAIHelper', 'JObject', [], [f_name = null, f_angleInfo = null], [], 'org.allbinary.game.ai.path', class).

jmethod('JcBasicDirectionAIHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicDirectionAIHelper', s, jnew, [l_name, l_angleInfo],
    [ret(alloc('JcBasicDirectionAIHelper', jinit_JcBasicDirectionAIHelper, [l_name, l_angleInfo], false))]).

jmethod('JcBasicDirectionAIHelper', i, jinit_JcBasicDirectionAIHelper, [l_name, l_angleInfo],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_angleInfo), l_angleInfo)]).

    
jmethod('JcBasicDirectionAIHelper', i, jm_turnAI, [l_frame],
    [nop,
        local(l_keyDirection, neg(i, 1)),
        local(l_directionAngle, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getFrameAngle, [l_frame])),
        local(l_angle, send(fld(this, f_angleInfo), jm_getAngle, [])),
        local(l_degrees, rt(math_abs, [bin(i, sub, l_directionAngle, conv(i, l_angle))])),
        if(cmp(lt, l_degrees, 180), [
            if(cmp(gt, conv(i, l_angle), l_directionAngle), [
                set(l_keyDirection, sf('JcCanvas', 'LEFT'))], [
                if(cmp(lt, conv(i, l_angle), l_directionAngle), [
                set(l_keyDirection, sf('JcCanvas', 'RIGHT'))], [])])], [
            if(cmp(gt, conv(i, l_angle), l_directionAngle), [
                set(l_keyDirection, sf('JcCanvas', 'RIGHT'))], [
                if(cmp(lt, conv(i, l_angle), l_directionAngle), [
                set(l_keyDirection, sf('JcCanvas', 'LEFT'))], [])])]),
        ret(l_keyDirection)]).

    
jmethod('JcBasicDirectionAIHelper', i, jm_getAIKeyPressed, [l_frame],
    [nop,
        local(l_angle, conv(s, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getFrameAngle, [send(l_frame, jm_intValue, [])]))),
        if(ne(send(fld(this, f_angleInfo), jm_getAngle, []), l_angle), [
            ret(send(this, jm_turnAI, [send(l_frame, jm_intValue, [])]))], [
            ret(sf('JcCanvas', 'UP'))])]).

    
jmethod('JcBasicDirectionAIHelper', i, jm_getAIKeyPressedFromDirection, [l_geographicMapDirectionData],
    [nop,
        local(l_keyDirection, neg(i, 1)),
        local(l_angleIncrementInfo, send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(eq(l_geographicMapDirectionData, fld(l_directionFactory, f_DOWN)), [
            set(l_keyDirection, send(this, jm_getAIKeyPressed, [fld(l_angleIncrementInfo, f_DOWN_FRAME)]))], [
            if(eq(l_geographicMapDirectionData, fld(l_directionFactory, f_UP)), [
            set(l_keyDirection, send(this, jm_getAIKeyPressed, [fld(l_angleIncrementInfo, f_UP_FRAME)]))], [
            if(eq(l_geographicMapDirectionData, fld(l_directionFactory, f_LEFT)), [
            set(l_keyDirection, send(this, jm_getAIKeyPressed, [fld(l_angleIncrementInfo, f_LEFT_FRAME)]))], [
            if(eq(l_geographicMapDirectionData, fld(l_directionFactory, f_RIGHT)), [
            set(l_keyDirection, send(this, jm_getAIKeyPressed, [fld(l_angleIncrementInfo, f_RIGHT_FRAME)]))], [])])])]),
        ret(l_keyDirection)]).

    
jmethod('JcBasicDirectionAIHelper', i, jm_getAngleInfoP, [],
    [nop,
        ret(fld(this, f_angleInfo))]).

    
jmethod('JcBasicDirectionAIHelper', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

