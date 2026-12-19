-- CONEXÕES
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPC = Tunnel.getInterface('vRP')

Creative = {}
Tunnel.bindInterface("bancada", Creative)
vCLIENT = Tunnel.getInterface("bancada")
vKEYBOARD = Tunnel.getInterface("keyboard")
local Objects = {}
bancadas = {}
local ImageUrl = config.ImageHost
local quantidadePolicia = config.QuantidadePolice
local dinheiro = config.DrogasValor-- valor de cada droga (1 qtd)
local drogas = config.Drogas

function Creative.getBancadas()
    return bancadas
end

function Creative.checkPolice()
	local source = source
	local Passport = vRP.Passport(source)
	if Passport then
        local Service,Total = vRP.NumPermission(config.Police)
        if Total >= quantidadePolicia then
            return true
        else
            TriggerClientEvent("Notify",source,config.Amarelo,"Contingente indisponível. é necessario "..quantidadePolicia.." Policiais.",5000)
        end
    end
    return false
end

function Creative.getDroga(perm)
    return drogas[perm],itemName(drogas[perm])
end

function Creative.returnDrugs(number)
    local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        if not bancadas[Passport] then
            bancadas[Passport] = {}
            for Index,item in pairs(drogas) do 
                local itemIndexValue = itemIndex(item)
                bancadas[Passport][Index] = {
                    item = item,
                    name = itemName(item),
                    image = itemIndexValue and (ImageUrl..itemIndexValue..".png") or (ImageUrl.."default.png"), -- Verificação adicionada
                    invQtd = vRP.ItemAmount(Passport,item),
                    counnInTable = 0
                }
            end
        else
            for Index,Value in pairs(bancadas[Passport]) do 
                bancadas[Passport][Index]["invQtd"] = vRP.ItemAmount(Passport,Value.item)
            end
        end  
    end
    return bancadas[Passport]
end


function Creative.AddDrug(Index,Number)
    local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        local Drug = bancadas[Passport][tonumber(Index)]["item"]
        local Keyboard = vKEYBOARD.keySingle(source,"Digite a quantidade de "..itemName(Drug).." para ser vendida: ")
        if Keyboard then
            local Amount = parseInt(Keyboard[1])
            if Amount > 0 and bancadas[Passport][Index]["counnInTable"] + Amount <= 200 and vRP.TakeItem(Passport,Drug,Amount,true) then
                bancadas[Passport][Index]["counnInTable"] = bancadas[Passport][Index]["counnInTable"] + Amount
                TriggerClientEvent("bancada:attCountInTable",source,Index,bancadas[Passport][Index]["counnInTable"])
                local table = {}
                for Index,Value in pairs(bancadas[Passport]) do 
                    for i = 1, Value["counnInTable"] do
                        table[#table+1] = Value.item
                    end
                end

                Objects[Number].props = table

                TriggerClientEvent("bancada:addProps",-1,Number,table)
                SendWebhookMessage(config.webhookDrogasAdded,"```prolog\n[ID]: "..Passport.." \n[ADD ITEM]: "..bancadas[Passport][Index]["item"].."\n[QUANTIDADE]:"..Amount.."  "..os.date("\n[Data]: %d/%m/%Y [Hora]: %H:%M:%S").." \r```",source)
            else
                TriggerClientEvent("Notify",source,config.Amarelo,"Quantidade inválida.",5000)
            end
        end
    end
end

function Creative.remDrug(Index,Number)
    local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        local Drug = bancadas[Passport][tonumber(Index)]["item"]
        local Keyboard = vKEYBOARD.keySingle(source,"Digite a quantidade de "..itemName(Drug).." para recolher: ")
        if Keyboard then
            local Amount = parseInt(Keyboard[1])
            if Amount > 0 then
                if bancadas[Passport][Index]["counnInTable"] >= Amount then
                    if vRP.InventoryWeight(Passport) + itemWeight(Drug)*Amount <= vRP.GetWeight(Passport) then
                        bancadas[Passport][Index]["counnInTable"] = bancadas[Passport][Index]["counnInTable"] - Amount
                        vRP.GenerateItem(Passport,Drug,Amount,true)
                        TriggerClientEvent("bancada:attCountInTable",source,Index,bancadas[Passport][Index]["counnInTable"])
                        local table = {}
                        for Index,Value in pairs(bancadas[Passport]) do 
                            for i = 1, Value["counnInTable"] do
                                table[#table+1] = Value.item
                            end
                        end

                        Objects[Number].props = table

                        TriggerClientEvent("bancada:remProps",-1,Number,table)
                        SendWebhookMessage(config.webhookRemove,"```prolog\n[ID]: "..Passport.." \n[REM ITEM]: "..bancadas[Passport][Index]["item"].."\n[QUANTIDADE]:"..Amount.."  "..os.date("\n[Data]: %d/%m/%Y [Hora]: %H:%M:%S").." \r```",source)
                    else
                        TriggerClientEvent("Notify",source,config.Verde,"Espaço insuficiente.",5000)
                    end
                else
                    TriggerClientEvent("Notify",source,config.Amarelo,"Não há <b>"..Amount.."x "..itemName(Drug).."</b> na bancada!",5000)
                end
            else
                TriggerClientEvent("Notify",source,config.Verde,"Quantidade inválida.",5000)
            end
        end
    end
end

function Creative.callPmesp()
	local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        if math.random(100) >= 70 then
            TriggerEvent("Wanted",source,Passport,300)
            local Coords = GetEntityCoords(GetPlayerPed(source))
            local Service = vRP.NumPermission("Policia")
            for Passports,Sources in pairs(Service) do
                async(function()
                    vRPC.PlaySound(Sources,"ATM_WINDOW","HUD_FRONTEND_DEFAULT_SOUNDSET")
                    TriggerClientEvent("NotifyPush",Sources,{ code = "QRU", title = "Denúncia Anônima", x = Coords["x"], y = Coords["y"], z = Coords["z"], criminal = "Suspeita de tráfico de drogas", time = "Recebido às "..os.date("%H:%M"), blipColor = 16 })
                end)
            end
        end
    end
end

RegisterServerEvent("bancada:Guardar")
AddEventHandler("bancada:Guardar", function(Number)
    local source = source
    local Passport = vRP.Passport(source)
    
    if Passport then
        if bancadas[Passport] then
            for Index, Value in pairs(bancadas[Passport]) do 
                if Value.counnInTable > 0 then
                    return TriggerClientEvent("Notify", source, config.Vermelho, "Existe droga na bancada!", 5000)
                end
            end 
            bancadas[Passport] = nil
        end  

        local Ped = GetPlayerPed(source)
        local Coords = GetEntityCoords(Ped)
        
        SendWebhookMessage(config.webhookExit, "```prolog\n[ID]: " .. Passport .. " \n[CDS]: " .. (json.encode(Coords)) .. "  ".. os.date("\n[Data]: %d/%m/%Y [Hora]: %H:%M:%S") .. " \r```", source)
        
        -- Remover a tenda associada ao jogador
        TriggerClientEvent("bancada:removerTenda", source)
        
        -- Guardar a mesa
        vRP.GenerateItem(Passport, "drugtable", 1, true)
        TriggerClientEvent("bancada:Remover", -1, Number)
        Objects[Number] = nil
    end
end)


-- SERVER SIDE (server.lua)
local TendasJogadores = {}

RegisterNetEvent("bancada:registrarTenda")
AddEventHandler("bancada:registrarTenda", function()
    local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        if TendasJogadores[Passport] then
            TriggerClientEvent("Notify", source, "vermelho", "Você já possui uma tenda ativa.", 5000)
        else
            TendasJogadores[Passport] = true
        end
    end
end)

RegisterNetEvent("bancada:desregistrarTenda")
AddEventHandler("bancada:desregistrarTenda", function()
    local source = source
    local Passport = vRP.Passport(source)
    if Passport then
        TendasJogadores[Passport] = nil
    end
end)




-- SERVER SIDE (server.lua)
function Creative.sellDrug(Number)
    local source = source
    local Passport = vRP.Passport(source)
    local Amount, Index = genTransaction(Passport)

    -- Enviar evento para o cliente mover a câmera
    TriggerClientEvent("bancada:moveCameraToNPC", source)

    -- Exibir a solicitação de venda
    if vRP.Request(source, getRandomMessage(bancadas[Passport][Index].item), getRandomMessage()) then
        if bancadas[Passport][Index]["counnInTable"] >= Amount then
            bancadas[Passport][Index]["counnInTable"] = bancadas[Passport][Index]["counnInTable"] - Amount
            local money = dinheiro[bancadas[Passport][Index].item] * Amount
            vRP.GenerateItem(Passport, config.Money, money)
            local table = {}
            for Index, Value in pairs(bancadas[Passport]) do
                for i = 1, Value["counnInTable"] do
                    table[#table + 1] = Value.item
                end
            end

            Objects[Number].props = table

            TriggerClientEvent("bancada:remProps", -1, Number, table)
            TriggerClientEvent("Notify", source, config.Verde, "Ta na mão, R$ " .. parseFormat(money) .. " por " .. Amount .. "x " .. itemName(bancadas[Passport][Index].item), 5000)
        else
            TriggerClientEvent("Notify", source, config.Verde, "Cadê as minhas " .. Amount .. "x " .. itemName(bancadas[Passport][Index].item) .. " no bagulho!", 5000)
        end
    end

    -- Retornar a câmera ao normal
    TriggerClientEvent("bancada:resetCamera", source)
end

local Active = {}
function genTransaction(Passport)
    local AvailableDrugs = {}

    -- Verifica quais drogas estão na bancada e adiciona à lista de disponíveis
    for Index, Value in pairs(bancadas[Passport]) do
        if Value["counnInTable"] and Value["counnInTable"] > 0 then
            table.insert(AvailableDrugs, { Index = Index, Amount = Value["counnInTable"] })
        end
    end

    -- Se não houver drogas disponíveis, a venda não acontece
    if #AvailableDrugs == 0 then
        return nil, nil
    end

    -- Escolher uma droga aleatória que esteja disponível na bancada
    local SelectedDrug = AvailableDrugs[math.random(#AvailableDrugs)]
    local Amount = math.random(1, math.min(SelectedDrug.Amount, 10)) -- Garante que não escolha mais do que há disponível

    return Amount, SelectedDrug.Index
end





-- Tabela de mensagens
Messages = config.Mensagens

-- Função para obter uma mensagem aleatória
function getRandomMessage()
    -- Semente do gerador de números aleatórios
    math.randomseed(os.time())
    -- Seleciona um índice aleatório de 1 ao tamanho da tabela Messages
    local randomIndex = math.random(1, #Messages)
    -- Retorna a mensagem aleatória
    return Messages[randomIndex]
end

function SendWebhookMessage(webhook,message,Source)
	if webhook ~= nil and webhook ~= "" then
		PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({content = message}), { ['Content-Type'] = 'application/json' })
	end
    if Source then
		TriggerClientEvent("Screenshot",Source,webhook)
	end
end



RegisterServerEvent("bancada:Adicionar")
AddEventHandler("bancada:Adicionar",function(Number,Table)
	Objects[Number] = Table
end)

AddEventHandler("Connect",function(Passport,source)
	TriggerClientEvent("bancada:Table",source,Objects)
end)

exports("canSell",function(source)
--[[     local playercoords = GetEntityCoords(GetPlayerPed(source))
    for i in ipairs(config.LocalCoords) do
        local coords = config.LocalCoords[i][1]
        local distance = #(playercoords - coords)
        if distance <= config.LocalCoords[i][4] then
            return true
        end
    end ]]
    return true
end)