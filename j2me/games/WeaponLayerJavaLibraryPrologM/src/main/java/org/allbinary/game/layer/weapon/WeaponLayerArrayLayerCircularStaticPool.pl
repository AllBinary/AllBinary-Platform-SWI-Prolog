% Generated Code Do Not Modify

jclass('JcWeaponLayerArrayLayerCircularStaticPool', 'JObject', [], [f_MAX = 0, f_circularIndexUtil = null, f_WEAPONLAYER_ARRAY = null, f_TWO_WEAPONLAYER_ARRAY = null, f_THREE_WEAPONLAYER_ARRAY = null], ['instance' = null], 'org.allbinary.game.layer.weapon', class).

jmethod('JcWeaponLayerArrayLayerCircularStaticPool', s, jclinit, [],
    [nop,
        set(sf('JcWeaponLayerArrayLayerCircularStaticPool', 'instance'), new('JcWeaponLayerArrayLayerCircularStaticPool', []))]).

jmethod('JcWeaponLayerArrayLayerCircularStaticPool', s, jnew, [],
    [ret(alloc('JcWeaponLayerArrayLayerCircularStaticPool', jinit_JcWeaponLayerArrayLayerCircularStaticPool, [], false))]).

jmethod('JcWeaponLayerArrayLayerCircularStaticPool', i, jinit_JcWeaponLayerArrayLayerCircularStaticPool, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX), 5),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [fld(this, f_MAX)])),
        set(fld(this, f_WEAPONLAYER_ARRAY), newarr([bin(i, mul, fld(this, f_MAX), 2)], null)),
        set(fld(this, f_TWO_WEAPONLAYER_ARRAY), newarr([fld(this, f_MAX)], null)),
        set(fld(this, f_THREE_WEAPONLAYER_ARRAY), newarr([fld(this, f_MAX)], null))]).

    
jmethod('JcWeaponLayerArrayLayerCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWeaponLayerArrayLayerCircularStaticPool', 'instance'))]).

    
jmethod('JcWeaponLayerArrayLayerCircularStaticPool', i, jm_init, [],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_MAX)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_WEAPONLAYER_ARRAY), l_index), newarr([1], null)),
            set(idx(fld(this, f_TWO_WEAPONLAYER_ARRAY), l_index), newarr([2], null)),
            set(idx(fld(this, f_THREE_WEAPONLAYER_ARRAY), l_index), newarr([3], null))]),
        set(fld(this, f_WEAPONLAYER_ARRAY), fld(this, f_WEAPONLAYER_ARRAY)),
        set(fld(this, f_TWO_WEAPONLAYER_ARRAY), fld(this, f_TWO_WEAPONLAYER_ARRAY)),
        set(fld(this, f_THREE_WEAPONLAYER_ARRAY), fld(this, f_THREE_WEAPONLAYER_ARRAY))]).

    
jmethod('JcWeaponLayerArrayLayerCircularStaticPool', i, jm_getWeaponLayerArrays, [l_size],
    [nop,
        if(eq(l_size, 1), [
            ret(fld(this, f_WEAPONLAYER_ARRAY))], [
            if(eq(l_size, 2), [
            ret(fld(this, f_TWO_WEAPONLAYER_ARRAY))], [
            if(eq(l_size, 3), [
            ret(fld(this, f_THREE_WEAPONLAYER_ARRAY))], [])])]),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWeaponLayerArrayLayerCircularStaticPool', i, jm_getInstanceArray, [l_size],
    [nop,
        local(l_weaponLayerArray, idx(send(this, jm_getWeaponLayerArrays, [l_size]), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        ret(l_weaponLayerArray)]).

