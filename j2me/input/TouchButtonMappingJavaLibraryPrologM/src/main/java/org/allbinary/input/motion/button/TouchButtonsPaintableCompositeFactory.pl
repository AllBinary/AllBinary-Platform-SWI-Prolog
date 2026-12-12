% Generated Code Do Not Modify

jclass('JcTouchButtonsPaintableCompositeFactory', 'JObject', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsPaintableCompositeFactory', s, jclinit, [],
    [nop]).

jmethod('JcTouchButtonsPaintableCompositeFactory', s, jnew, [],
    [ret(alloc('JcTouchButtonsPaintableCompositeFactory', jinit_JcTouchButtonsPaintableCompositeFactory, [], false))]).

jmethod('JcTouchButtonsPaintableCompositeFactory', i, jinit_JcTouchButtonsPaintableCompositeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTouchButtonsPaintableCompositeFactory', s, jm_getInstance, [l_inputMappingInterface, l_basicColor],
    [nop,
        ret(new('JcTouchButtonsPaintableComposite', [l_inputMappingInterface, l_basicColor]))]).

