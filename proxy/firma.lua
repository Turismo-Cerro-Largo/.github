core.register_action("preparar_firma", { "http-req" }, function(txn)
    local hora = tostring(os.time()) .. "000"
    local ip = txn.f:src()
    txn:set_var("txn.hora", hora)
    txn:set_var("txn.ip", ip)
    txn:set_var("txn.datos_firma", table.concat({ hora, ip, txn.f:method(), txn.f:path() }, "\n"))
end)
