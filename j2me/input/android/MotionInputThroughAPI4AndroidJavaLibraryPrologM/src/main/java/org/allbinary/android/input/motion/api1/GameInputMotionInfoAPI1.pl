% Generated Code Do Not Modify

jclass('JcGameInputMotionInfoAPI1', 'JcGameInputMotionInfo', [], [], ['instance' = null], 'org.allbinary.android.input.motion.api1', class).

jmethod('JcGameInputMotionInfoAPI1', s, jclinit, [],
    [nop,
        do(scall('JcGameInputMotionInfo', jclinit, [])),
        set(sf('JcGameInputMotionInfoAPI1', 'instance'), new('JcGameInputMotionInfoAPI1', []))]).

    
jmethod('JcGameInputMotionInfoAPI1', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInputMotionInfoAPI1', 'instance'))]).

    
jmethod('JcGameInputMotionInfoAPI1', s, jnew, [],
    [ret(alloc('JcGameInputMotionInfoAPI1', jinit_JcGameInputMotionInfoAPI1, [], false))]).

jmethod('JcGameInputMotionInfoAPI1', i, jinit_JcGameInputMotionInfoAPI1, [],
    [nop,
        do(nv(this, 'JcGameInputMotionInfo', jinit_JcGameInputMotionInfo, [4, 1]))]).

