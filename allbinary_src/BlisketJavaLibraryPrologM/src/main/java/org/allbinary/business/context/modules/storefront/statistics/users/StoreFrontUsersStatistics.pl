% Generated Code Do Not Modify

jclass('JcStoreFrontUsersStatistics', 'JObject', ['JcStoreFrontUsersStatisticsInterface'], [f_totalNumberOfUsers = null, f_totalUsersByRoleHashMap = null], [], 'org.allbinary.business.context.modules.storefront.statistics.users', class).

jmethod('JcStoreFrontUsersStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontUsersStatistics', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcStoreFrontUsersStatistics', jinit_JcStoreFrontUsersStatistics, [l_storeFrontInterface], false))]).

jmethod('JcStoreFrontUsersStatistics', i, jinit_JcStoreFrontUsersStatistics, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_totalUsersByRoleHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_userEntityInterface, scall('JcUserEntityFactory', jm_getInstance, [])),
        local(l_userVector, send(l_userEntityInterface, jm_getCustomers, [])),
        set(fld(this, f_totalNumberOfUsers), send(l_userVector, jm_size, [])),
        local(l_size, send(l_userVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userInterface, send(l_userVector, jm_get, [l_index])),
            local(l_nextUserRole, send(l_userInterface, jm_getRole, [])),
            local(l_currentNumberOfUsersForRole, send(this, jm_getNewTotal, [l_nextUserRole])),
            do(send(fld(this, f_totalUsersByRoleHashMap), jm_put, [l_nextUserRole, l_currentNumberOfUsersForRole]))])]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_getNewTotal, [l_userRole],
    [nop,
        local(l_numberOfUsersForRoleLong, send(fld(this, f_totalUsersByRoleHashMap), jm_get, [l_userRole])),
        if(eq(l_numberOfUsersForRoleLong, null), [
            set(l_numberOfUsersForRoleLong, 0)], []),
        ret(bin(l, add, send(l_numberOfUsersForRoleLong, jm_longValue, []), 1))]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_getNumberOfUsers, [],
    [nop,
        ret(fld(this, f_totalNumberOfUsers))]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_getNumberOfUsersByRole, [l_role],
    [nop,
        local(l_totalForRole, send(fld(this, f_totalUsersByRoleHashMap), jm_get, [l_role])),
        ret(l_totalForRole)]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontUsersStatisticsData', jm_getInstance, []), f_NUMBEROFUSERS), send(send(this, jm_getNumberOfUsers, []), jm_toString, [])])),
        local(l_setOfUserRoles, send(fld(this, f_totalUsersByRoleHashMap), jm_keySet, [])),
        local(l_nextUserRole, null),
        local(l_userRoleArray, send(l_setOfUserRoles, jm_toArray, [])),
        local(l_size, alen(l_userRoleArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextUserRole, idx(l_userRoleArray, l_index)),
            local(l_totalForRole, send(fld(this, f_totalUsersByRoleHashMap), jm_get, [l_nextUserRole])),
            do(send(l_hashMap, jm_put, [send(l_nextUserRole, jm_toString, []), send(l_totalForRole, jm_toString, [])]))]),
        ret(l_hashMap)]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_toVector, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreFrontUsersStatistics', i, jm_getKey, [],
    [nop,
        ret(null)]).

