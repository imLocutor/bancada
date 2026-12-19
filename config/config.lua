config = {}

config.ImageHost = "nui://vrp/config/inventory/%s.png"

config.PropDrogas = "drogascspp" -- Prop das drogas ; "drogascspp"

config.Tenda = "prop_gazebo_02" -- Prop da Tenda -- -- -- prop_gazebo_03/prop_gazebo_02/prop_gazebo_01

config.Time = 2000 -- 2 Segundos para cada npc vir

config.DistanceNpc = 2.5 -- 2 Metros

config.Money = "dollarsroll" -- Spawn do item de dinheiro que você quer que o npc pague

config.Drogas = { -- Drogas que irão aparecer na Bancada
    "joint",
    "meth",
    "cocaine",
    "lancaperfume"
}

config.DrogasValor = { -- Valor de cada Droga
    ["joint"] = 1000,
    ["meth"] = 1000,
    ["cocaine"] = 1000,
    ["lancaperfume"] = 1000,
}

config.Police = "Police" -- Group de Policia da Sua Base

config.QuantidadePolice = 0 -- Quandidade de Policiais para poder usar a Bancada / Caso seja 0 a opção abaixo não interfere em nada

config.LocalCoords = { -- Local aonde terá mais chance da Policia ser acionada
	{ vec3(-1767.89,-36.46,72.99),80,0,20.0,500 },
    { vec3(-2199.29,-276.47,53.97),80,0,20.0,310 }
}

--------------
-- Notifys
--------------

config.Amarelo =     "amarelo" -- Dependendo da sua notify o amarelo pode ser     "aviso"

config.Verde = "verde" -- Dependendo da sua notify o verde pode ser "sucess"

config.Vermelho = "vermelho" -- Dependendo da sua notify o vermelho pode ser "error"

--------------
-- Mensagens
--------------
config.Mensagens = {
    'Eae, meu chapa! Tô em busca daquele conteúdo diferenciado, sabe? Tem a parada da boa pra vender? 👀💨',
    'Oi, boa noite me vê 2 Ck de 20 cria? 🌬️💨',
    'Oba oba, 4 po de 5 família? 🌬️💨',
    'Coe cria bom, tem skank paizão? Me vê 2 ai paizão? 🌬️💨',
    'Parada de 20 pai a forte? 🌬️💨',
    'Matin de 10 mano, me da uma aí? 🌬️💨',
    'cria tem? É quanto? Me da um ai paizão? 🌬️💨',
    'Solta a braba de galo aí pra nois marola no baile mais tarde? 🌬️💨',
    'Me vé uma Droga ai? 🌬️💨',
    'Boa me vé um Chá? 🌬️💨',
    'Tem de 10 padrinho? 🌬️💨',
    'Tem 2 do bom Chefe? 🌬️💨',
    'Tem a braba ai? 🌬️💨',
    'Visão da boca tem droga? 🌬️💨',
    'Fé, droga de 20 cria? 🌬️💨'
}

config.Npc = {
    "a_f_m_beach_01",  
    "a_f_m_bevhills_01",  
    "a_f_m_bevhills_02",  
    "a_f_m_bodybuild_01",  
    "a_f_m_business_02",  
    "a_f_m_downtown_01",  
    "a_f_m_eastsa_01",  
    "a_f_m_eastsa_02",  
    "a_f_m_fatbla_01",  
    "a_f_m_fatcult_01",  
    "a_f_m_fatwhite_01",  
    "a_f_m_ktown_01",  
    "a_f_m_ktown_02",  
    "a_f_m_prolhost_01",  
    "a_f_m_salton_01",  
    "a_f_m_skidrow_01",  
    "a_f_m_soucent_01",  
    "a_f_m_soucent_02",  
    "a_f_m_soucentmc_01",  
    "a_f_m_tourist_01",  
    "a_f_m_tramp_01",  
    "a_f_m_trampbeac_01",  
    "a_f_o_genstreet_01",  
    "a_f_o_indian_01",  
    "a_f_o_ktown_01",  
    "a_f_o_salton_01",  
    "a_f_o_soucent_01",  
    "a_f_o_soucent_02",  
    "a_f_y_beach_01",  
    "a_f_y_bevhills_01",  
    "a_f_y_bevhills_02",  
    "a_f_y_bevhills_03",  
    "a_f_y_bevhills_04",  
    "a_f_y_business_01",  
    "a_f_y_business_02",  
    "a_f_y_business_03",  
    "a_f_y_business_04",  
    "a_f_y_eastsa_01",  
    "a_f_y_eastsa_02",  
    "a_f_y_eastsa_03",  
    "a_f_y_epsilon_01",  
    "a_f_y_fitness_01",  
    "a_f_y_fitness_02",  
    "a_f_y_genhot_01",  
    "a_f_y_golfer_01",  
    "a_f_y_hiker_01",  
    "a_f_y_hippie_01",  
    "a_f_y_hipster_01",  
    "a_f_y_hipster_02",  
    "a_f_y_hipster_03",  
    "a_f_y_hipster_04",  
    "a_f_y_indian_01",  
    "a_f_y_juggalo_01",  
    "a_f_y_runner_01",  
    "a_f_y_rurmeth_01",  
    "a_f_y_scdressy_01",  
    "a_f_y_skater_01",  
    "a_f_y_soucent_01",  
    "a_f_y_soucent_02",  
    "a_f_y_soucent_03",  
    "a_f_y_tennis_01",  
    "a_f_y_topless_01",  
    "a_f_y_tourist_01",  
    "a_f_y_tourist_02",  
    "a_f_y_vinewood_01",  
    "a_f_y_vinewood_02",  
    "a_f_y_vinewood_03",  
    "a_f_y_vinewood_04",  
    "a_f_y_yoga_01",  
    "a_m_m_acult_01",  
    "a_m_m_afriamer_01",  
    "a_m_m_beach_01",  
    "a_m_m_beach_02",  
    "a_m_m_bevhills_01",  
    "a_m_m_bevhills_02",  
    "a_m_m_business_01",  
    "a_m_m_eastsa_01",  
    "a_m_m_eastsa_02",  
    "a_m_m_farmer_01",  
    "a_m_m_fatlatin_01",  
    "a_m_m_genfat_01",  
    "a_m_m_genfat_02",  
    "a_m_m_golfer_01",  
    "a_m_m_hasjew_01",  
    "a_m_m_hillbilly_01",  
    "a_m_m_hillbilly_02",  
    "a_m_m_indian_01",  
    "a_m_m_ktown_01",  
    "a_m_m_ktown_02",  
    "a_m_m_malibu_01",  
    "a_m_m_mexcntry_01",  
    "a_m_m_mexlabor_01",  
    "a_m_m_og_boss_01",  
    "a_m_m_paparazzi_01",  
    "a_m_m_polynesian_01",  
    "a_m_m_prolhost_01",  
    "a_m_m_rurmeth_01",  
    "a_m_m_salton_01",  
    "a_m_m_salton_02",  
    "a_m_m_salton_03",  
    "a_m_m_salton_04",  
    "a_m_m_skater_01",  
    "a_m_m_skidrow_01",  
    "a_m_m_socenlat_01",  
    "a_m_m_soucent_01",  
    "a_m_m_soucent_02",  
    "a_m_m_soucent_03",  
    "a_m_m_soucent_04",  
    "a_m_m_stlat_02",  
    "a_m_m_tennis_01",  
    "a_m_m_tourist_01",  
    "a_m_m_tramp_01",  
    "a_m_m_trampbeac_01",  
    "a_m_m_transvest_01",  
    "a_m_m_transvest_02",  
    "a_m_o_acult_01",  
    "a_m_o_acult_02",  
    "a_m_o_beach_01",  
    "a_m_o_genstreet_01",  
    "a_m_o_ktown_01",  
    "a_m_o_salton_01",  
    "a_m_o_soucent_01",  
    "a_m_o_soucent_02",  
    "a_m_o_soucent_03",  
    "a_m_o_tramp_01",  
    "a_m_y_acult_01",  
    "a_m_y_acult_02",  
    "a_m_y_beach_01",  
    "a_m_y_beach_02",  
    "a_m_y_beach_03",  
    "a_m_y_beachvesp_01",  
    "a_m_y_beachvesp_02",  
    "a_m_y_bevhills_01",  
    "a_m_y_bevhills_02",  
    "a_m_y_breakdance_01",  
    "a_m_y_busicas_01",  
    "a_m_y_business_01",  
    "a_m_y_business_02",  
    "a_m_y_business_03",  
    "a_m_y_clubcust_01",  
    "a_m_y_clubcust_02",  
    "a_m_y_clubcust_03",  
    "a_m_y_cyclist_01",  
    "a_m_y_dhill_01",  
    "a_m_y_downtown_01",  
    "a_m_y_eastsa_01",  
    "a_m_y_eastsa_02",  
    "a_m_y_epsilon_01",  
    "a_m_y_epsilon_02",  
    "a_m_y_gay_01",  
    "a_m_y_gay_02",  
    "a_m_y_genstreet_01",  
    "a_m_y_genstreet_02",  
    "a_m_y_golfer_01",  
    "a_m_y_hasjew_01",  
    "a_m_y_hiker_01",  
    "a_m_y_hipster_01",  
    "a_m_y_hipster_02",  
    "a_m_y_hipster_03",  
    "a_m_y_indian_01",  
    "a_m_y_jetski_01",  
    "a_m_y_juggalo_01",  
    "a_m_y_ktown_01",  
    "a_m_y_ktown_02",  
    "a_m_y_latino_01",  
    "a_m_y_methhead_01",  
    "a_m_y_mexthug_01",  
    "a_m_y_motox_01",  
    "a_m_y_motox_02",  
    "a_m_y_musclbeac_01",  
    "a_m_y_musclbeac_02",  
    "a_m_y_polynesian_01",  
    "a_m_y_roadcyc_01",  
    "a_m_y_runner_01",  
    "a_m_y_runner_02",  
    "a_m_y_salton_01",  
    "a_m_y_skater_01",  
    "a_m_y_skater_02",  
    "a_m_y_soucent_01",  
    "a_m_y_soucent_02",  
    "a_m_y_soucent_03",  
    "a_m_y_soucent_04",  
    "a_m_y_stbla_01",  
    "a_m_y_stbla_02",  
    "a_m_y_stlat_01",  
    "a_m_y_stwhi_01",  
    "a_m_y_stwhi_02",  
    "a_m_y_sunbathe_01",  
    "a_m_y_surfer_01",  
    "a_m_y_vindouche_01",  
    "a_m_y_vinewood_01",  
    "a_m_y_vinewood_02",  
    "a_m_y_vinewood_03",  
    "a_m_y_vinewood_04",  
    "a_m_y_yoga_01"  

}

-- config.Npc = {
--         "a_m_m_genfat_01",
--     "g_m_m_chicold_01",
--     "csb_stripper_01",
--     "cs_wade",
--     "g_f_y_vagos_01",
--     "csb_ballasog",
--     "g_m_y_ballaorig_01",
--     "g_m_y_famca_01",
--     "g_m_y_famdnf_01",
--     "g_m_y_salvaboss_01"    
-- }

--------------
-- WebHooks
--------------

config.webhookDrogasAdded = "" -- Log de Drogas adicionados
config.webhookRemove = "" -- Log de Drogas removidas
config.webhookExit = "" -- Log de Bancada guardada
