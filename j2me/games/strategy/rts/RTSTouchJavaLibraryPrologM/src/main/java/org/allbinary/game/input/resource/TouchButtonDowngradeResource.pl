% Generated Code Do Not Modify

jclass('JcTouchButtonDowngradeResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.game.input.resource', class).

jmethod('JcTouchButtonDowngradeResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonDowngradeResource', 'instance'), new('JcTouchButtonDowngradeResource', []))]).

    
jmethod('JcTouchButtonDowngradeResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonDowngradeResource', 'instance'))]).

    
jmethod('JcTouchButtonDowngradeResource', s, jnew, [],
    [ret(alloc('JcTouchButtonDowngradeResource', jinit_JcTouchButtonDowngradeResource, [], false))]).

jmethod('JcTouchButtonDowngradeResource', i, jinit_JcTouchButtonDowngradeResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png"]))]).

