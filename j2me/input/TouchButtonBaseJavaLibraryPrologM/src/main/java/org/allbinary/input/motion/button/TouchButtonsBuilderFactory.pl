% Generated Code Do Not Modify

jclass('JcTouchButtonsBuilderFactory', 'JObject', [], [], ['NO_TOUCH_BUTTON_BUILDER_FACTORY' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsBuilderFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchButtonsBuilderFactory', 'NO_TOUCH_BUTTON_BUILDER_FACTORY'), new('JcTouchButtonsBuilderFactory', []))]).

jmethod('JcTouchButtonsBuilderFactory', s, jnew, [],
    [ret(alloc('JcTouchButtonsBuilderFactory', jinit_JcTouchButtonsBuilderFactory, [], false))]).

jmethod('JcTouchButtonsBuilderFactory', i, jinit_JcTouchButtonsBuilderFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTouchButtonsBuilderFactory', i, jm_getInstance, [],
    [nop,
        ret(scall('JcNoButtonsTouchInputFactory', jm_getInstance, []))]).

