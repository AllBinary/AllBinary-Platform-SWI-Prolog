% Generated Code Do Not Modify

jclass('JcMineWeaponResources', 'JcBasicGameResources', [], [f_DROP_TEXT_RESOURCE = null, f_DROP_RESOURCE = null, f_DROP_ICON_RESOURCE = null], ['instance' = null], 'org.allbinary.game.ag.layer.weapon.mine', class).

jmethod('JcMineWeaponResources', s, jclinit, [],
    [nop,
        do(scall('JcBasicGameResources', jclinit, [])),
        set(sf('JcMineWeaponResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcMineWeaponResources', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcMineWeaponResources', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcMineWeaponResources', 'instance'), new('JcMineWeaponResources', []))], []),
        ret(sf('JcMineWeaponResources', 'instance'))]).

    
jmethod('JcMineWeaponResources', s, jnew, [],
    [ret(alloc('JcMineWeaponResources', jinit_JcMineWeaponResources, [], false))]).

jmethod('JcMineWeaponResources', i, jinit_JcMineWeaponResources, [],
    [nop,
        do(nv(this, 'JcBasicGameResources', jinit_JcBasicGameResources, [])),
        set(fld(this, f_DROP_TEXT_RESOURCE), "/mine_drop_text_20_by_20.png"),
        set(fld(this, f_DROP_RESOURCE), "/mine_drop_20_by_20.png"),
        set(fld(this, f_DROP_ICON_RESOURCE), "/mine_drop_icon_20_by_20.png"),
        local(l_ROOT, "/mine"),
        local(l_SMALL, "_20_by_20.png"),
        local(l_MEDIUM, l_SMALL),
        local(l_SIZE_FOUR, l_SMALL),
        local(l_SIZE_FIVE, l_SMALL),
        local(l_SIZE_SIX, l_SMALL),
        local(l_SIZE, arr([l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])),
        do(sup(this, 'JcBasicGameResources', jm_init, [l_ROOT, l_SIZE]))]).

