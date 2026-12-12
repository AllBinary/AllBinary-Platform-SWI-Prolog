% Generated Code Do Not Modify

jclass('JcGameInputMotionInfoAPI5', 'JcGameInputMotionInfo', [], [], ['instance' = null], 'org.allbinary.android.input.motion.api5', class).

jmethod('JcGameInputMotionInfoAPI5', s, jclinit, [],
    [nop,
        do(scall('JcGameInputMotionInfo', jclinit, [])),
        set(sf('JcGameInputMotionInfoAPI5', 'instance'), new('JcGameInputMotionInfoAPI5', []))]).

    
jmethod('JcGameInputMotionInfoAPI5', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInputMotionInfoAPI5', 'instance'))]).

    
jmethod('JcGameInputMotionInfoAPI5', s, jnew, [],
    [ret(alloc('JcGameInputMotionInfoAPI5', jinit_JcGameInputMotionInfoAPI5, [], false))]).

jmethod('JcGameInputMotionInfoAPI5', i, jinit_JcGameInputMotionInfoAPI5, [],
    [nop,
        do(nv(this, 'JcGameInputMotionInfo', jinit_JcGameInputMotionInfo, [sf('JcInteger', 'MAX_VALUE'), 10]))]).

