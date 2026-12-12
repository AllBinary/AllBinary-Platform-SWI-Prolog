% Generated Code Do Not Modify

jclass('JcGameInputMotionInfo', 'JObject', [], [f_MAX_API = 0, f_MAX_POINTERS = 0], [], 'org.allbinary.android.input.motion', class).

jmethod('JcGameInputMotionInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcGameInputMotionInfo', s, jnew, [l_maxApi, l_maxPointers],
    [ret(alloc('JcGameInputMotionInfo', jinit_JcGameInputMotionInfo, [l_maxApi, l_maxPointers], false))]).

jmethod('JcGameInputMotionInfo', i, jinit_JcGameInputMotionInfo, [l_maxApi, l_maxPointers],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX_API), l_maxApi),
        set(fld(this, f_MAX_POINTERS), l_maxPointers)]).

