% Generated Code Do Not Modify

jclass('JcMotionRectangleConstraints', 'JObject', ['JcMotionRectangleConstraintsInterface'], [f_minDimension = null, f_maxDimension = null, f_maxMotionRectangles = 0, f_minArea = 0], [], 'org.allbinary.input.automation.module', class).

jmethod('JcMotionRectangleConstraints', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionRectangleConstraints', s, jnew, [],
    [ret(alloc('JcMotionRectangleConstraints', jinit_JcMotionRectangleConstraints, [], false))]).

jmethod('JcMotionRectangleConstraints', i, jinit_JcMotionRectangleConstraints, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_getMinDimension, [],
    [nop,
        ret(fld(this, f_minDimension))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_getMaxDimension, [],
    [nop,
        ret(fld(this, f_maxDimension))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_isTooSmall, [l_rectangle],
    [nop,
        if(or(cmp(lt, fld(l_rectangle, f_width), fld(send(this, jm_getMinDimension, []), f_width)), cmp(lt, fld(l_rectangle, f_height), fld(send(this, jm_getMinDimension, []), f_height))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcMotionRectangleConstraints', i, jm_isAreaTooSmall, [l_rectangle],
    [nop,
        if(cmp(lt, bin(i, mul, fld(l_rectangle, f_width), fld(l_rectangle, f_height)), send(this, jm_getMinArea, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcMotionRectangleConstraints', i, jm_isTooBig, [l_rectangle],
    [nop,
        if(or(cmp(gt, fld(l_rectangle, f_width), fld(send(this, jm_getMaxDimension, []), f_width)), cmp(gt, fld(l_rectangle, f_height), fld(send(this, jm_getMaxDimension, []), f_height))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcMotionRectangleConstraints', i, jm_isValid, [l_frame, l_bufferedImage, l_rectangle],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_setMinDimension, [l_minDimension],
    [nop,
        set(fld(this, f_minDimension), l_minDimension)]).

    
jmethod('JcMotionRectangleConstraints', i, jm_setMaxDimension, [l_maxDimension],
    [nop,
        set(fld(this, f_maxDimension), l_maxDimension)]).

    
jmethod('JcMotionRectangleConstraints', i, jm_getMaxMotionRectangles, [],
    [nop,
        ret(fld(this, f_maxMotionRectangles))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_setMaxMotionRectangles, [l_maxMotionRectangles],
    [nop,
        set(fld(this, f_maxMotionRectangles), l_maxMotionRectangles)]).

    
jmethod('JcMotionRectangleConstraints', i, jm_getMinArea, [],
    [nop,
        ret(fld(this, f_minArea))]).

    
jmethod('JcMotionRectangleConstraints', i, jm_setMinArea, [l_minArea],
    [nop,
        set(fld(this, f_minArea), l_minArea)]).

