% Generated Code Do Not Modify

jclass('JcLocalPlayerInputIdFactory', 'JObject', [], [f_logUtil = null, f_MAX_NUMBER_OF_PLAYERS = 0, f_MAX_FAST_DEVICEID = 0, f_deviceIdToplayerId = null, f_playerIdToDeviceId = null, f_playersInPlay = null, f_totalDevicesMapped = 0], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcLocalPlayerInputIdFactory', s, jclinit, [],
    [nop,
        set(sf('JcLocalPlayerInputIdFactory', 'instance'), new('JcLocalPlayerInputIdFactory', []))]).

    
jmethod('JcLocalPlayerInputIdFactory', s, jnew, [],
    [ret(alloc('JcLocalPlayerInputIdFactory', jinit_JcLocalPlayerInputIdFactory, [], false))]).

jmethod('JcLocalPlayerInputIdFactory', i, jinit_JcLocalPlayerInputIdFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_MAX_NUMBER_OF_PLAYERS), 6),
        set(fld(this, f_MAX_FAST_DEVICEID), 65),
        set(fld(this, f_deviceIdToplayerId), newarr([fld(this, f_MAX_FAST_DEVICEID)], 0)),
        set(fld(this, f_playerIdToDeviceId), newarr([fld(this, f_MAX_NUMBER_OF_PLAYERS)], 0)),
        set(fld(this, f_playersInPlay), newarr([fld(this, f_MAX_NUMBER_OF_PLAYERS)], false)),
        set(fld(this, f_totalDevicesMapped), 0),
        for([local(l_index, bin(i, sub, alen(fld(this, f_deviceIdToplayerId)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_deviceIdToplayerId), l_index), neg(i, 1))])]).

    
jmethod('JcLocalPlayerInputIdFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLocalPlayerInputIdFactory', 'instance'))]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_getDeviceId, [l_playerInputId],
    [nop,
        ret(idx(fld(this, f_playerIdToDeviceId), l_playerInputId))]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_getPlayerForDevice, [l_deviceId],
    [nop,
        local(l_index, 0),
        if(cmp(lt, l_deviceId, fld(this, f_MAX_FAST_DEVICEID)), [
            local(l_playerInputId, idx(fld(this, f_deviceIdToplayerId), l_deviceId)),
            if(ne(l_playerInputId, neg(i, 1)), [
                ret(l_playerInputId)], [])], [
            for([set(l_index, bin(i, sub, fld(this, f_totalDevicesMapped), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                if(eq(idx(fld(this, f_playerIdToDeviceId), l_index), l_deviceId), [
                    ret(l_index)], [])])]),
        set(l_index, fld(this, f_totalDevicesMapped)),
        if(cmp(lt, l_deviceId, fld(this, f_MAX_FAST_DEVICEID)), [
            set(idx(fld(this, f_deviceIdToplayerId), l_deviceId), l_index)], [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, ["Added DeviceId: "]), jm_appendint, [l_deviceId]), jm_append, [" beyond fast Id list"]), jm_toString, []), this, "getPlayerForDevice"]))]),
        set(idx(fld(this, f_playerIdToDeviceId), l_index), l_deviceId),
        do(send(scall('JcAnalogLocationInputFactory', jm_getInstance, []), jm_addPlayer, [fld(this, f_totalDevicesMapped)])),
        do(pre(fld(this, f_totalDevicesMapped), i, 1)),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Added DeviceId: "]), jm_appendint, [l_deviceId]), jm_append, [" at: "]), jm_appendint, [l_index]), jm_append, [" Total: "]), jm_appendint, [fld(this, f_totalDevicesMapped)]), jm_toString, []), this, "getPlayerForDevice"])),
        ret(l_index)]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_getTotalDevicesInPlay, [],
    [nop,
        local(l_total, 0),
        for([local(l_index, bin(i, sub, fld(this, f_totalDevicesMapped), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(eq(idx(fld(this, f_playersInPlay), l_index), true), [
                do(pre(l_total, i, 1))], [])]),
        ret(l_total)]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_isPlayerInPlay, [l_playerInputId],
    [nop,
        ret(idx(fld(this, f_playersInPlay), l_playerInputId))]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_setPlayerInPlay, [l_playerInputId],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Setting PlayerInPlay with playerInputId: "]), jm_appendint, [l_playerInputId]), jm_toString, []), this, "setPlayerInPlay"])),
        set(idx(fld(this, f_playersInPlay), l_playerInputId), true)]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_setPlayerOutOfPlay, [l_playerInputId],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Setting PlayerOutOfPlay with playerInputId: "]), jm_appendint, [l_playerInputId]), jm_toString, []), this, "setPlayerOutOfPlay"])),
        set(idx(fld(this, f_playersInPlay), l_playerInputId), false)]).

    
jmethod('JcLocalPlayerInputIdFactory', i, jm_getPlayersInPlay, [],
    [nop,
        ret(fld(this, f_playersInPlay))]).

