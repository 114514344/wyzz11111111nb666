local _A=0 local _B=1 local _C for _=1,30 do _C=_A+_B _A=_B _B=_C end local _D=function(_x)return _x*_A-_B end local _E={_A,_B,_C} for _i=1,#_E do _E[_i]=_D(_E[_i]) end local _F=function() local _g=0 for _=1,100 do _g=_g+1 end return _g end local _H=_F()local _b64c="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" local function _b64(_in) local _o="" local _a=0 local _b=0 for _i=1,#_in do local _v=_b64c:find(_in:sub(_i,_i),1,true) if _v then _v=_v-1 _a=_a*64+_v _b=_b+6 if _b>=8 then _b=_b-8 _o=_o..string.char(math.floor(_a/2^_b)) _a=_a%2^_b end end end return _o end local _S=setmetatable({},{__index=function(_t,_k)local _v=_b64(_k)rawset(_t,_k,_v)return _v end})
╔═══════════════════════════════════════════════╗ ║                                               ║ ║              多游戏脚本加载器                  ║
║                                               ║
╚═══════════════════════════════════════════════╝ ]] local _77s5xqoyga9zn4npk = game:GetService(_S["UGxheWVycw=="])
local _i0kawkql0p37cq = _77s5xqoyga9zn4npk.LocalPlayer
local _pnaithmu8yzjx = _S["MTA4NDkzMjEyNQ=="] local _gcrzy195de = _S["bG9hZGVyX2NvbmZpZy50eHQ="] local _z7k49h6qsn = { { placeId = 77843161404023,
        name = _S["6aSQ5Y6F"],
display = _S["57uP6JCl5LiA5a626aSQ5Y6FIMK3IOWKoOmAn+eJiA=="],
        url = _S["aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tLzExNDUxNDM0NC93eXp6MTExMTExMTFuYjY2Ni8yZjQzY2Q0ZTM5YmVjNDlkZWQzMDFiNWFlMWIwZDIxMzliYjBmMzBkLyVFNyVCQiU4RiVFOCU5MCVBNSVFNCVCOCU4MCVFNSVBRSVCNiVFOSVBNCU5MCVFNSU4RSU4NS5sdWE="],
arg = nil, }, { placeId = 137233438285284, name = _S["6bih5Zy6"], display = _S["6bih5Zy66ISa5pys"],
        url = _S["aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tLzExNDUxNDM0NC93eXp6MTExMTExMTFuYjY2Ni8yZjQzY2Q0ZTM5YmVjNDlkZWQzMDFiNWFlMWIwZDIxMzliYjBmMzBkLyVFOSVCOCVBMSVFNSU5QyVCQSVFOCU4NCU5QSVFNiU5QyVBQy5sdWE="],
arg = nil, }, { placeId = 107778070777162, name = _S["6bih6JuL"], display = _S["5YG36LWw5LiA5Liq6bih6JuL"],
        url = _S["aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tLzExNDUxNDM0NC93eXp6MTExMTExMTFuYjY2Ni9yZWZzL2hlYWRzL21haW4vJUU1JTgxJUI3JUU4JTlCJThCLmx1YQ=="],
arg = nil, }, } local _1ay7pmr3rlkpacto52 = { [_S["am1idmhuag=="]] = true, [_S["MjAxMjgxMjAxMjgx"]] = true, [_S["NzloZW5ydWFu"]] = true, }
local function _jkku1cv3sker4n3()
local _159o7nv1jx29ceyap = false
    for _ in pairs(_1ay7pmr3rlkpacto52) do
_159o7nv1jx29ceyap = true break
    end
    if not _159o7nv1jx29ceyap then
return true
    end
    if _1ay7pmr3rlkpacto52[_i0kawkql0p37cq.Name] then
return true else pcall(function() setclipboard(_pnaithmu8yzjx) end) pcall(function()
            if syn and syn.write_clipboard then
syn.write_clipboard(_pnaithmu8yzjx)
            end
end) wait(0.3) _i0kawkql0p37cq:Kick(_S["5L2g5rKh5pyJ6KKr5Yqg5YWl55m95ZCN5Y2VXG7nvqTlj7flt7LlpI3liLY6IA=="] .. _pnaithmu8yzjx) return false
    end
end
local function _i5kxw37fj8fz0h842() local _asv0ologm5 = game.Name local _rlmcupw3hdvoii = game.PlaceId
    for i = 1, #_z7k49h6qsn do
local _qfmwuqv6es8axxwavz = _z7k49h6qsn[i]
        if _qfmwuqv6es8axxwavz.placeId and _qfmwuqv6es8axxwavz.placeId == _rlmcupw3hdvoii then
return _qfmwuqv6es8axxwavz
        end
    end
local _ale8zi6mmwa5hrg4g = _asv0ologm5:lower()
    for i = 1, #_z7k49h6qsn do
local _qfmwuqv6es8axxwavz = _z7k49h6qsn[i]
        if _qfmwuqv6es8axxwavz.name and _ale8zi6mmwa5hrg4g:find(_qfmwuqv6es8axxwavz.name:lower(), 1, true) then
return _qfmwuqv6es8axxwavz
        end
    end
return nil
end
local function _rl1hm0fjbwx4yzy() local _uyhwfh9lv5rqql74k = _i5kxw37fj8fz0h842()
    if _uyhwfh9lv5rqql74k then
pcall(function() game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], { Title = _S["5Yqg6L295oiQ5Yqf"],
                Text = _S["5q2j5Zyo5Yqg6L29OiA="] .. _uyhwfh9lv5rqql74k.display,
Duration = 3, }) end) local _tgr5epeksx8, err = pcall(function() local _55xsx9mlkw77w2j = game:HttpGet(_uyhwfh9lv5rqql74k.url)
            if _uyhwfh9lv5rqql74k.arg then
loadstring(_55xsx9mlkw77w2j)(_uyhwfh9lv5rqql74k.arg) else loadstring(_55xsx9mlkw77w2j)()
            end
end)
        if not _tgr5epeksx8 then
warn(_S["W+WKoOi9veWZqF0g5Yqg6L295aSx6LSlOg=="], err) pcall(function()
                game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
Title = _S["5Yqg6L295aSx6LSl"], Text = tostring(err), Duration = 5, }) end)
        end
else pcall(function() game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], { Title = _S["5pqC5LiN5pSv5oyB"],
                Text = _S["5b2T5YmN5ri45oiPOiA="] .. game.Name,
Duration = 5, }) end)
    end
end
local _7s46ndb4ayg = (writefile and readfile) local function _gfzawtq66i3g()
    if not _7s46ndb4ayg then return false end
    if isfile and isfile(_gcrzy195de) then
return readfile(_gcrzy195de) == _S["dHJ1ZQ=="]
    end
return false
end
local function _j6q8rmn5kxstz()
    if _7s46ndb4ayg then
writefile(_gcrzy195de, _S["dHJ1ZQ=="])
    end
end
if _gfzawtq66i3g() then
    if _jkku1cv3sker4n3() then
_rl1hm0fjbwx4yzy()
    end
return
end
local _v5ugiq4t7r = Instance.new(_S["U2NyZWVuR3Vp"]) _v5ugiq4t7r.Parent = game.CoreGui _v5ugiq4t7r.ResetOnSpawn = false
local _rf3ujujbmnh = Instance.new(_S["RnJhbWU="])
_rf3ujujbmnh.Size = UDim2.new(0, 340, 0, 220) _rf3ujujbmnh.AnchorPoint = Vector2.new(0.5, 0.5) _rf3ujujbmnh.Position = UDim2.new(0.5, 0, 0.5, 0)
_rf3ujujbmnh.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
_rf3ujujbmnh.BackgroundTransparency = 0.1 _rf3ujujbmnh.Parent = _v5ugiq4t7r _rf3ujujbmnh.Active = true _rf3ujujbmnh.Draggable = true
local _emxc3mv5nv = Instance.new(_S["VUlDb3JuZXI="])
_emxc3mv5nv.CornerRadius = UDim.new(0, 14) _emxc3mv5nv.Parent = _rf3ujujbmnh local _2farbu80zcm = Instance.new(_S["VGV4dExhYmVs"])
_2farbu80zcm.Size = UDim2.new(1, 0, 0, 40)
_2farbu80zcm.Position = UDim2.new(0, 0, 0, 12) _2farbu80zcm.Text = _S["6ISa5pys5Yqg6L295Zmo"] _2farbu80zcm.TextColor3 = Color3.new(1, 1, 1)
_2farbu80zcm.BackgroundTransparency = 1
_2farbu80zcm.Font = Enum.Font.SourceSansBold _2farbu80zcm.TextSize = 22 _2farbu80zcm.Parent = _rf3ujujbmnh
local _zb6rzek0gd4 = Instance.new(_S["VGV4dExhYmVs"])
_zb6rzek0gd4.Size = UDim2.new(1, 0, 0, 25) _zb6rzek0gd4.Position = UDim2.new(0, 0, 0, 50) _zb6rzek0gd4.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="]
_zb6rzek0gd4.TextColor3 = Color3.fromRGB(170, 170, 170)
_zb6rzek0gd4.BackgroundTransparency = 1 _zb6rzek0gd4.Font = Enum.Font.SourceSans _zb6rzek0gd4.TextSize = 14 _zb6rzek0gd4.Parent = _rf3ujujbmnh
local _bmgs7yxgr7 = Instance.new(_S["VGV4dExhYmVs"])
_bmgs7yxgr7.Size = UDim2.new(1, 0, 0, 35) _bmgs7yxgr7.Position = UDim2.new(0, 0, 0, 80) _bmgs7yxgr7.Text = _S["UVHnvqQ6IA=="] .. _pnaithmu8yzjx
_bmgs7yxgr7.TextColor3 = Color3.fromRGB(100, 180, 255)
_bmgs7yxgr7.BackgroundTransparency = 1 _bmgs7yxgr7.Font = Enum.Font.SourceSansBold _bmgs7yxgr7.TextSize = 20 _bmgs7yxgr7.Parent = _rf3ujujbmnh
local _qlonway0ew8 = false
local _89du216zjab8 = Instance.new(_S["VGV4dEJ1dHRvbg=="]) _89du216zjab8.Size = UDim2.new(0, 20, 0, 20)
_89du216zjab8.Position = UDim2.new(0, 30, 0, 130)
_89du216zjab8.BackgroundColor3 = Color3.fromRGB(45, 45, 55) _89du216zjab8.Text = _S[""] _89du216zjab8.TextColor3 = Color3.fromRGB(100, 255, 120)
_89du216zjab8.TextSize = 16
_89du216zjab8.Font = Enum.Font.SourceSansBold _89du216zjab8.Parent = _rf3ujujbmnh local _fpokeihmy7ysmv = Instance.new(_S["VUlDb3JuZXI="])
_fpokeihmy7ysmv.CornerRadius = UDim.new(0, 4)
_fpokeihmy7ysmv.Parent = _89du216zjab8 local _nk86ppj21vsk = Instance.new(_S["VGV4dExhYmVs"]) _nk86ppj21vsk.Size = UDim2.new(0, 150, 0, 22)
_nk86ppj21vsk.Position = UDim2.new(0, 58, 0, 129)
_nk86ppj21vsk.Text = _S["5LiN5YaN5o+Q56S6"] _nk86ppj21vsk.TextColor3 = Color3.new(1, 1, 1) _nk86ppj21vsk.BackgroundTransparency = 1
_nk86ppj21vsk.TextXAlignment = Enum.TextXAlignment.Left
_nk86ppj21vsk.Font = Enum.Font.SourceSans _nk86ppj21vsk.TextSize = 14 _nk86ppj21vsk.Parent = _rf3ujujbmnh
_89du216zjab8.MouseButton1Click:Connect(function()
_qlonway0ew8 = not _qlonway0ew8 _89du216zjab8.Text = _qlonway0ew8 and _S["4pyT"] or _S[""] end) local function _3d11nyv4qh917vqji(_t1i3j1fx2i13gyiccu)
    _t1i3j1fx2i13gyiccu.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_t1i3j1fx2i13gyiccu.TextColor3 = Color3.new(1, 1, 1) _t1i3j1fx2i13gyiccu.Font = Enum.Font.SourceSansBold _t1i3j1fx2i13gyiccu.TextSize = 14
    _t1i3j1fx2i13gyiccu.AutoButtonColor = false
local _kzmwfmfbmg4y = Instance.new(_S["VUlDb3JuZXI="]) _kzmwfmfbmg4y.CornerRadius = UDim.new(0, 8) _kzmwfmfbmg4y.Parent = _t1i3j1fx2i13gyiccu
    _t1i3j1fx2i13gyiccu.MouseEnter:Connect(function()
_t1i3j1fx2i13gyiccu.BackgroundColor3 = Color3.fromRGB(55, 55, 70) end) _t1i3j1fx2i13gyiccu.MouseLeave:Connect(function()
        _t1i3j1fx2i13gyiccu.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
end)
end
local _wlr3o0iicr7d7 = Instance.new(_S["VGV4dEJ1dHRvbg=="]) _wlr3o0iicr7d7.Size = UDim2.new(0.38, 0, 0, 42)
_wlr3o0iicr7d7.Position = UDim2.new(0.08, 0, 1, -58)
_wlr3o0iicr7d7.Text = _S["55u05o6l5L2/55So"] _wlr3o0iicr7d7.Parent = _rf3ujujbmnh _3d11nyv4qh917vqji(_wlr3o0iicr7d7)
_wlr3o0iicr7d7.MouseButton1Click:Connect(function()
    if not _jkku1cv3sker4n3() then return end
    if _qlonway0ew8 then _j6q8rmn5kxstz() end
_v5ugiq4t7r:Destroy() _rl1hm0fjbwx4yzy() end) local _613g44vorey = Instance.new(_S["VGV4dEJ1dHRvbg=="]) _613g44vorey.Size = UDim2.new(0.46, 0, 0, 42)
_613g44vorey.Position = UDim2.new(0.5, 0, 1, -58)
_613g44vorey.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="] _613g44vorey.Parent = _rf3ujujbmnh _3d11nyv4qh917vqji(_613g44vorey)
_613g44vorey.MouseButton1Click:Connect(function()
    if not _jkku1cv3sker4n3() then return end
pcall(function() setclipboard(_pnaithmu8yzjx) end) pcall(function()
        if syn and syn.write_clipboard then
syn.write_clipboard(_pnaithmu8yzjx)
        end
end)
    if _qlonway0ew8 then _j6q8rmn5kxstz() end
_613g44vorey.Text = _S["576k5Y+35bey5aSN5Yi2IOKckw=="] _613g44vorey.BackgroundColor3 = Color3.fromRGB(60, 150, 80) wait(0.6) _v5ugiq4t7r:Destroy()
    _rl1hm0fjbwx4yzy()
end)