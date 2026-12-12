% Generated Code Do Not Modify

jclass('JcTouchButtonUpgradeResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.game.input.resource', class).

jmethod('JcTouchButtonUpgradeResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonUpgradeResource', 'instance'), new('JcTouchButtonUpgradeResource', []))]).

    
jmethod('JcTouchButtonUpgradeResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonUpgradeResource', 'instance'))]).

    
jmethod('JcTouchButtonUpgradeResource', s, jnew, [],
    [ret(alloc('JcTouchButtonUpgradeResource', jinit_JcTouchButtonUpgradeResource, [], false))]).

jmethod('JcTouchButtonUpgradeResource', i, jinit_JcTouchButtonUpgradeResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png"]))]).

