local _A=0 local _B=1 local _C
for _=1,30 do _C=_A+_B _A=_B _B=_C end
local _D=function(_x)return _x*_A-_B end
local _E={_A,_B,_C}
for _i=1,#_E do _E[_i]=_D(_E[_i]) end
local _b64c="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" local function _b64(_in)
local _o=""local _a=0 local _b=0
for _i=1,#_in do
local _v=_b64c:find(_in:sub(_i,_i),1,true) if _v then _v=_v-1 _a=_a*64+_v _b=_b+6
if _b>=8 then _b=_b-8 _o=_o..string.char(math.floor(_a/2^_b)) _a=_a%2^_b end
end end return _o end
local _S=setmetatable({},{__index=function(_t,_k)local _v=_b64(_k)rawset(_t,_k,_v)return _v end}) local _F=function()
local _g=0 for _=1,100 do _g=_g+1 end return _g
end
local _H=_F() local _v1zbny4cbxxgwaqulw = game:GetService(_S["UGxheWVycw=="])
local _glogl36g25o2k = _v1zbny4cbxxgwaqulw.LocalPlayer
local _k46ikumpi7 = _S["MTA4NDkzMjEyNQ=="] local _5q077cfugkts = _S["bG9hZGVyX2NvbmZpZy50eHQ="]
local _eryuv1fakct3ibu03 = {
{ placeId = 77843161404023, name = _S["6aSQ5Y6F"], display = _S["57uP6JCl5LiA5a626aSQ5Y6FIMK3IOWKoOmAn+eJiA=="],
        url = _S["aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tLzExNDUxNDM0NC93eXp6MTExMTExMTFuYjY2Ni8yZjQzY2Q0ZTM5YmVjNDlkZWQzMDFiNWFlMWIwZDIxMzliYjBmMzBkLyVFNyVCQiU4RiVFOCU5MCVBNSVFNCVCOCU4MCVFNSVBRSVCNiVFOSVBNCU5MCVFNSU4RSU4NS5sdWE="],
arg = nil, }, { placeId = 137233438285284, name = _S["6bih5Zy6"], display = _S["6bih5Zy66ISa5pys"],
        url = _S["aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tLzExNDUxNDM0NC93eXp6MTExMTExMTFuYjY2Ni8yZjQzY2Q0ZTM5YmVjNDlkZWQzMDFiNWFlMWIwZDIxMzliYjBmMzBkLyVFOSVCOCVBMSVFNSU5QyVCQSVFOCU4NCU5QSVFNiU5QyVBQy5sdWE="],
arg = nil, }, } local _rzdqqqpqwc5kte4rcm = { [_S["am1idmhuag=="]] = true, [_S["MjAxMjgxMjAxMjgx"]] = true,
 [_S["NzloZW5ydWFu"]] = true,
} local function _gkwjg39or5o1dm6hy5() local _e55ucx881x2jlaw1mb = false
    for _ in pairs(_rzdqqqpqwc5kte4rcm) do
_e55ucx881x2jlaw1mb = true break
    end
    if not _e55ucx881x2jlaw1mb then
return true
    end
    if _rzdqqqpqwc5kte4rcm[_glogl36g25o2k.Name] then
return true else pcall(function() setclipboard(_k46ikumpi7) end) pcall(function()
            if syn and syn.write_clipboard then
syn.write_clipboard(_k46ikumpi7)
            end
end) wait(0.3)
        _glogl36g25o2k:Kick(_S["5L2g5rKh5pyJ6KKr5Yqg5YWl55m95ZCN5Y2VXG7nvqTlj7flt7LlpI3liLY6IA=="] .. _k46ikumpi7)
return false
    end
end
local function _e7yokip2viqb() local _knea49kcfjdk = game.Name local _tqcpu5stzh3d = game.PlaceId
    for i = 1, #_eryuv1fakct3ibu03 do
local _5bgxwhls1oxe = _eryuv1fakct3ibu03[i]
        if _5bgxwhls1oxe.placeId and _5bgxwhls1oxe.placeId == _tqcpu5stzh3d then
return _5bgxwhls1oxe
        end
    end
local _x0izapax2c = _knea49kcfjdk:lower()
    for i = 1, #_eryuv1fakct3ibu03 do
local _5bgxwhls1oxe = _eryuv1fakct3ibu03[i]
        if _5bgxwhls1oxe.name and _x0izapax2c:find(_5bgxwhls1oxe.name:lower(), 1, true) then
return _5bgxwhls1oxe
        end
    end
return nil
end
local function _huccgmqf0otf147hhz() local _4ytmn1o8to3xjepgd = _e7yokip2viqb()
    if _4ytmn1o8to3xjepgd then
pcall(function() game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
                Title = _S["5Yqg6L295oiQ5Yqf"],
Text = _S["5q2j5Zyo5Yqg6L29OiA="] .. _4ytmn1o8to3xjepgd.display, Duration = 3, }) end)
        local _ybd1nj9f7pls56jlek, err = pcall(function()
local _ipivt6tavpozb = game:HttpGet(_4ytmn1o8to3xjepgd.url)
            if _4ytmn1o8to3xjepgd.arg then
loadstring(_ipivt6tavpozb)(_4ytmn1o8to3xjepgd.arg) else loadstring(_ipivt6tavpozb)()
            end
end)
        if not _ybd1nj9f7pls56jlek then
warn(_S["W+WKoOi9veWZqF0g5Yqg6L295aSx6LSlOg=="], err) pcall(function()
                game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
Title = _S["5Yqg6L295aSx6LSl"], Text = tostring(err), Duration = 5, }) end)
        end
else pcall(function() game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
                Title = _S["5pqC5LiN5pSv5oyB"],
Text = _S["5b2T5YmN5ri45oiPOiA="] .. game.Name, Duration = 5, }) end)
    end
end
local _7azhnpqalysnnk = (writefile and readfile) local function _4uoy51exww()
    if not _7azhnpqalysnnk then return false end
    if isfile and isfile(_5q077cfugkts) then
return readfile(_5q077cfugkts) == _S["dHJ1ZQ=="]
    end
return false
end
local function _x2a4mvzxy5g()
    if _7azhnpqalysnnk then
writefile(_5q077cfugkts, _S["dHJ1ZQ=="])
    end
end
if _4uoy51exww() then
    if _gkwjg39or5o1dm6hy5() then
_huccgmqf0otf147hhz()
    end
return
end
local _89kacok6ovepq = Instance.new(_S["U2NyZWVuR3Vp"]) _89kacok6ovepq.Parent = game.CoreGui
_89kacok6ovepq.ResetOnSpawn = false
local _qs649jqjaewrf1fn = Instance.new(_S["RnJhbWU="]) _qs649jqjaewrf1fn.Size = UDim2.new(0, 340, 0, 220)
_qs649jqjaewrf1fn.AnchorPoint = Vector2.new(0.5, 0.5)
_qs649jqjaewrf1fn.Position = UDim2.new(0.5, 0, 0.5, 0) _qs649jqjaewrf1fn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
_qs649jqjaewrf1fn.BackgroundTransparency = 0.1
_qs649jqjaewrf1fn.Parent = _89kacok6ovepq _qs649jqjaewrf1fn.Active = true _qs649jqjaewrf1fn.Draggable = true
local _qxxemhygd7p5ka = Instance.new(_S["VUlDb3JuZXI="])
_qxxemhygd7p5ka.CornerRadius = UDim.new(0, 14) _qxxemhygd7p5ka.Parent = _qs649jqjaewrf1fn
local _vn5jt5u97vto = Instance.new(_S["VGV4dExhYmVs"])
_vn5jt5u97vto.Size = UDim2.new(1, 0, 0, 40) _vn5jt5u97vto.Position = UDim2.new(0, 0, 0, 12)
_vn5jt5u97vto.Text = _S["6ISa5pys5Yqg6L295Zmo"]
_vn5jt5u97vto.TextColor3 = Color3.new(1, 1, 1) _vn5jt5u97vto.BackgroundTransparency = 1
_vn5jt5u97vto.Font = Enum.Font.SourceSansBold
_vn5jt5u97vto.TextSize = 22 _vn5jt5u97vto.Parent = _qs649jqjaewrf1fn
local _fofh5gdspojcnkr = Instance.new(_S["VGV4dExhYmVs"])
_fofh5gdspojcnkr.Size = UDim2.new(1, 0, 0, 25) _fofh5gdspojcnkr.Position = UDim2.new(0, 0, 0, 50)
_fofh5gdspojcnkr.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="]
_fofh5gdspojcnkr.TextColor3 = Color3.fromRGB(170, 170, 170) _fofh5gdspojcnkr.BackgroundTransparency = 1
_fofh5gdspojcnkr.Font = Enum.Font.SourceSans
_fofh5gdspojcnkr.TextSize = 14 _fofh5gdspojcnkr.Parent = _qs649jqjaewrf1fn
local _g4pjaz2zid0ta = Instance.new(_S["VGV4dExhYmVs"])
_g4pjaz2zid0ta.Size = UDim2.new(1, 0, 0, 35) _g4pjaz2zid0ta.Position = UDim2.new(0, 0, 0, 80)
_g4pjaz2zid0ta.Text = _S["UVHnvqQ6IA=="] .. _k46ikumpi7
_g4pjaz2zid0ta.TextColor3 = Color3.fromRGB(100, 180, 255) _g4pjaz2zid0ta.BackgroundTransparency = 1
_g4pjaz2zid0ta.Font = Enum.Font.SourceSansBold
_g4pjaz2zid0ta.TextSize = 20 _g4pjaz2zid0ta.Parent = _qs649jqjaewrf1fn local _q77qa8adr76 = false
local _j8y71o6hwmoeqj0h2 = Instance.new(_S["VGV4dEJ1dHRvbg=="])
_j8y71o6hwmoeqj0h2.Size = UDim2.new(0, 20, 0, 20) _j8y71o6hwmoeqj0h2.Position = UDim2.new(0, 30, 0, 130)
_j8y71o6hwmoeqj0h2.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
_j8y71o6hwmoeqj0h2.Text = _S[""] _j8y71o6hwmoeqj0h2.TextColor3 = Color3.fromRGB(100, 255, 120)
_j8y71o6hwmoeqj0h2.TextSize = 16
_j8y71o6hwmoeqj0h2.Font = Enum.Font.SourceSansBold _j8y71o6hwmoeqj0h2.Parent = _qs649jqjaewrf1fn
local _kncjscgoqf = Instance.new(_S["VUlDb3JuZXI="])
_kncjscgoqf.CornerRadius = UDim.new(0, 4) _kncjscgoqf.Parent = _j8y71o6hwmoeqj0h2
local _rrllg7htk34b = Instance.new(_S["VGV4dExhYmVs"])
_rrllg7htk34b.Size = UDim2.new(0, 150, 0, 22) _rrllg7htk34b.Position = UDim2.new(0, 58, 0, 129)
_rrllg7htk34b.Text = _S["5LiN5YaN5o+Q56S6"]
_rrllg7htk34b.TextColor3 = Color3.new(1, 1, 1) _rrllg7htk34b.BackgroundTransparency = 1
_rrllg7htk34b.TextXAlignment = Enum.TextXAlignment.Left
_rrllg7htk34b.Font = Enum.Font.SourceSans _rrllg7htk34b.TextSize = 14 _rrllg7htk34b.Parent = _qs649jqjaewrf1fn
_j8y71o6hwmoeqj0h2.MouseButton1Click:Connect(function()
_q77qa8adr76 = not _q77qa8adr76 _j8y71o6hwmoeqj0h2.Text = _q77qa8adr76 and _S["4pyT"] or _S[""] end)
local function _k61gn3h331p(_0f87jfxz1s8nyev)
_0f87jfxz1s8nyev.BackgroundColor3 = Color3.fromRGB(35, 35, 45) _0f87jfxz1s8nyev.TextColor3 = Color3.new(1, 1, 1)
    _0f87jfxz1s8nyev.Font = Enum.Font.SourceSansBold
_0f87jfxz1s8nyev.TextSize = 14 _0f87jfxz1s8nyev.AutoButtonColor = false
    local _12jc9pg6e5ydtp72iv = Instance.new(_S["VUlDb3JuZXI="])
_12jc9pg6e5ydtp72iv.CornerRadius = UDim.new(0, 8) _12jc9pg6e5ydtp72iv.Parent = _0f87jfxz1s8nyev
    _0f87jfxz1s8nyev.MouseEnter:Connect(function()
_0f87jfxz1s8nyev.BackgroundColor3 = Color3.fromRGB(55, 55, 70) end) _0f87jfxz1s8nyev.MouseLeave:Connect(function()
        _0f87jfxz1s8nyev.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
end)
end
local _rwf3s0m1ova41c9g = Instance.new(_S["VGV4dEJ1dHRvbg=="]) _rwf3s0m1ova41c9g.Size = UDim2.new(0.38, 0, 0, 42)
_rwf3s0m1ova41c9g.Position = UDim2.new(0.08, 0, 1, -58)
_rwf3s0m1ova41c9g.Text = _S["55u05o6l5L2/55So"] _rwf3s0m1ova41c9g.Parent = _qs649jqjaewrf1fn
_k61gn3h331p(_rwf3s0m1ova41c9g)
_rwf3s0m1ova41c9g.MouseButton1Click:Connect(function()
    if not _gkwjg39or5o1dm6hy5() then return end
    if _q77qa8adr76 then _x2a4mvzxy5g() end
_89kacok6ovepq:Destroy() _huccgmqf0otf147hhz() end) local _19gkrr0ra2kbt6vm = Instance.new(_S["VGV4dEJ1dHRvbg=="])
_19gkrr0ra2kbt6vm.Size = UDim2.new(0.46, 0, 0, 42)
_19gkrr0ra2kbt6vm.Position = UDim2.new(0.5, 0, 1, -58) _19gkrr0ra2kbt6vm.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="]
_19gkrr0ra2kbt6vm.Parent = _qs649jqjaewrf1fn
_k61gn3h331p(_19gkrr0ra2kbt6vm) _19gkrr0ra2kbt6vm.MouseButton1Click:Connect(function()
    if not _gkwjg39or5o1dm6hy5() then return end
pcall(function() setclipboard(_k46ikumpi7) end) pcall(function()
        if syn and syn.write_clipboard then
syn.write_clipboard(_k46ikumpi7)
        end
end)
    if _q77qa8adr76 then _x2a4mvzxy5g() end
_19gkrr0ra2kbt6vm.Text = _S["576k5Y+35bey5aSN5Yi2IOKckw=="]
    _19gkrr0ra2kbt6vm.BackgroundColor3 = Color3.fromRGB(60, 150, 80)
wait(0.6) _89kacok6ovepq:Destroy() _huccgmqf0otf147hhz() end)