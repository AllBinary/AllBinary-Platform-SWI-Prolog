% Generated Code Do Not Modify

jclass('JcMotionGestureInput', 'JcInput', [], [], [], 'org.allbinary.input.motion.gesture', class).

jmethod('JcMotionGestureInput', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, []))]).

    
jmethod('JcMotionGestureInput', s, jnew, [l_id, l_name],
    [ret(alloc('JcMotionGestureInput', jinit_JcMotionGestureInput, [l_id, l_name], false))]).

jmethod('JcMotionGestureInput', i, jinit_JcMotionGestureInput, [l_id, l_name],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_id, l_name])),
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        do(send(l_inputFactory, jm_add, [send(this, jm_getId, []), this]))]).

