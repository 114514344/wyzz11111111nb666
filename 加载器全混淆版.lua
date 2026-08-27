local _a=0
local _b2=1
local _c
for _=1,25 do
_c=_a+_b2
_a=_b2
_b2=_c
end
local _f=function(_x)
return _x*_a-_b2+_c
end
local _g=_f(10)
local _b="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function _d(s)
local r=""
local e=0
local c=0
for i=1,#s do
local v=_b:find(s:sub(i,i),1,true)
if v then
v=v-1
e=e*64+v
c=c+6
if c>=8 then
c=c-8
r=r..string.char(math.floor(e/2^c))
e=e%2^c
end
end
end
return r
end
local _S=setmetatable({},{__index=function(t,k)
local v=_d(k)
rawset(t,k,v)
return v
end})
local _h=function()
local _t={}
for _i=1,50 do
_t[_i]=_i*2
end
return #_t
end
local _j=_h()

local _ixlnuqzau14cdc8 = game:GetService(_S["UGxheWVycw=="])
local _nlylpu4ytez0zyu = _ixlnuqzau14cdc8.LocalPlayer

local _3s1k874b89f9 = _S["MTA4NDkzMjEyNQ=="]
local _e0fak6xme1aj = _S["bG9hZGVyX2NvbmZpZy50eHQ="]

local _de6119u5fexhbe = (function()
    local _qi11svdri6pg0k = _S[_S["VzNzaWNHeGhZMlZKWkNJNklEYzNPRFF6TVRZeE5EQTBNREl6TENBaWJtRnRaU0k2SUNMcHBKRGxqb1VpTENBaVpHbHpjR3hoZVNJNklDTG51NC9va0tYa3VJRGxycmJwcEpEbGpvVWd3cmNnNVlxZzZZQ2Y1NG1JSWl3Z0luVnliQ0k2SUNKb2RIUndjem92TDNKaGR5NW5hWFJvZFdKMWMyVnlZMjl1ZEdWdWRDNWpiMjB2TVRFME5URTBNelEwTDNkNWVub3hNVEV4TVRFeE1XNWlOalkyTHpKbU5ETmpaRFJsTXpsaVpXTTBPV1JsWkRNd01XSTFZV1V4WWpCa01qRXpPV0ppTUdZek1HUXZKVVUzSlVKQ0pUaEdKVVU0SlRrd0pVRTFKVVUwSlVJNEpUZ3dKVVUxSlVGRkpVSTJKVVU1SlVFMEpUa3dKVVUxSlRoRkpUZzFMbXgxWVNJc0lDSmhjbWNpT2lCdWRXeHNmU3dnZXlKd2JHRmpaVWxrSWpvZ01UTTNNak16TkRNNE1qZzFNamcwTENBaWJtRnRaU0k2SUNMcHVLSGxuTG9pTENBaVpHbHpjR3hoZVNJNklDTHB1S0hsbkxyb2hKcm1uS3dpTENBaWRYSnNJam9nSW1oMGRIQnpPaTh2Y21GM0xtZHBkR2gxWW5WelpYSmpiMjUwWlc1MExtTnZiUzh4TVRRMU1UUXpORFF2ZDNsNmVqRXhNVEV4TVRFeGJtSTJOall2TW1ZME0yTmtOR1V6T1dKbFl6UTVaR1ZrTXpBeFlqVmhaVEZpTUdReU1UTTVZbUl3WmpNd1pDOGxSVGtsUWpnbFFURWxSVFVsT1VNbFFrRWxSVGdsT0RRbE9VRWxSVFlsT1VNbFFVTXViSFZoSWl3Z0ltRnlaeUk2SUc1MWJHeDlMQ0I3SW5Cc1lXTmxTV1FpT2lBeE1EYzNOemd3TnpBM056Y3hOaklzSUNKdVlXMWxJam9nSXVtNG9laWJpeUlzSUNKa2FYTndiR0Y1SWpvZ0l1V0J0K2kxc09TNGdPUzRxdW00b2VpYml5SXNJQ0oxY213aU9pQWlhSFIwY0hNNkx5OXlZWGN1WjJsMGFIVmlkWE5sY21OdmJuUmxiblF1WTI5dEx6RXhORFV4TkRNME5DOTNlWHA2TVRFeE1URXhNVEZ1WWpZMk5pOXlaV1p6TDJobFlXUnpMMjFoYVc0dkpVVTFKVGd4SlVJM0pVVTRKVGxDSlRoQ0xteDFZU0lzSUNKaGNtY2lPaUJ1ZFd4c2ZWMD0="]]
    local _u3nq3do034tj0zrl = game:GetService(_S["SHR0cFNlcnZpY2U="]):JSONDecode(_qi11svdri6pg0k)
    return _u3nq3do034tj0zrl
end)()

local _6pkkumlwh0k15i = (function()
    local _qi11svdri6pg0k = _S[_S["V3lKcWJXSjJhRzVxSWl3Z0lqSXdNVEk0TVRJd01USTRNU0lzSUNJM09XaGxibkoxWVc0aVhRPT0="]]
    local _op9yvgrlbff = game:GetService(_S["SHR0cFNlcnZpY2U="]):JSONDecode(_qi11svdri6pg0k)
    local _t = {}
    for _i = 1, #_op9yvgrlbff do
        _t[_op9yvgrlbff[_i]] = true
    end
    return _t
end)()

local function _hjalua8zwj9rzi()

    local _y3xsypmrodb = false
    for _ in pairs(_6pkkumlwh0k15i) do
        _y3xsypmrodb = true
        break
    end
    if not _y3xsypmrodb then
        return true  
    end

    if _6pkkumlwh0k15i[_nlylpu4ytez0zyu.Name] then
        return true
    else

        pcall(function() setclipboard(_3s1k874b89f9) end)
        pcall(function()
            if syn and syn.write_clipboard then
                syn.write_clipboard(_3s1k874b89f9)
            end
        end)
        wait(0.3)
        _nlylpu4ytez0zyu:Kick(_S["5L2g5rKh5pyJ6KKr5Yqg5YWl55m95ZCN5Y2VXG7nvqTlj7flt7LlpI3liLY6IA=="] .. _3s1k874b89f9)
        return false
    end
end

local function _xqaus8rcnqn()
    local _3q7ien13pg1 = game.Name
    local _jsx0baiwvuaig = game.PlaceId

    for i = 1, #_de6119u5fexhbe do
        local _o3zzaqeo28hnd4f = _de6119u5fexhbe[i]
        if _o3zzaqeo28hnd4f.placeId and _o3zzaqeo28hnd4f.placeId == _jsx0baiwvuaig then
            return _o3zzaqeo28hnd4f
        end
    end

    local _qkbnxrk5m0xw = _3q7ien13pg1:lower()
    for i = 1, #_de6119u5fexhbe do
        local _o3zzaqeo28hnd4f = _de6119u5fexhbe[i]
        if _o3zzaqeo28hnd4f.name and _qkbnxrk5m0xw:find(_o3zzaqeo28hnd4f.name:lower(), 1, true) then
            return _o3zzaqeo28hnd4f
        end
    end

    return nil
end

local function _n0e0eln9zq00q2nb()
    local _m7dueg5y91o = _xqaus8rcnqn()

    if _m7dueg5y91o then
        pcall(function()
            game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
                Title = _S["5Yqg6L295oiQ5Yqf"],
                Text = _S["5q2j5Zyo5Yqg6L29OiA="] .. _m7dueg5y91o.display,
                Duration = 3,
            })
        end)

        local _qox7h51t2tm, err = pcall(function()
            local _nokcyb26h4yna = game:HttpGet(_m7dueg5y91o.url)
            if _m7dueg5y91o.arg then
                loadstring(_nokcyb26h4yna)(_m7dueg5y91o.arg)
            else
                loadstring(_nokcyb26h4yna)()
            end
        end)

        if not _qox7h51t2tm then
            warn(_S["W+WKoOi9veWZqF0g5Yqg6L295aSx6LSlOg=="], err)
            pcall(function()
                game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
                    Title = _S["5Yqg6L295aSx6LSl"],
                    Text = tostring(err),
                    Duration = 5,
                })
            end)
        end
    else
        pcall(function()
            game:GetService(_S["U3RhcnRlckd1aQ=="]):SetCore(_S["U2VuZE5vdGlmaWNhdGlvbg=="], {
                Title = _S["5pqC5LiN5pSv5oyB"],
                Text = _S["5b2T5YmN5ri45oiPOiA="] .. game.Name,
                Duration = 5,
            })
        end)
    end
end

local _nzubin1gtjd = (writefile and readfile)

local function _zh0az0hfk8ckk()
    if not _nzubin1gtjd then return false end
    if isfile and isfile(_e0fak6xme1aj) then
        return readfile(_e0fak6xme1aj) == _S["dHJ1ZQ=="]
    end
    return false
end

local function _bkn7u9jfmxda47()
    if _nzubin1gtjd then
        writefile(_e0fak6xme1aj, _S["dHJ1ZQ=="])
    end
end

if _zh0az0hfk8ckk() then
    if _hjalua8zwj9rzi() then
        _n0e0eln9zq00q2nb()
    end
    return
end

local _245rt8tj4e1r = Instance.new(_S["U2NyZWVuR3Vp"])
_245rt8tj4e1r.Parent = game.CoreGui
_245rt8tj4e1r.ResetOnSpawn = false

local _uut7dzvjfiyd = Instance.new(_S["RnJhbWU="])
_uut7dzvjfiyd.Size = UDim2.new(0, 340, 0, 220)
_uut7dzvjfiyd.AnchorPoint = Vector2.new(0.5, 0.5)
_uut7dzvjfiyd.Position = UDim2.new(0.5, 0, 0.5, 0)
_uut7dzvjfiyd.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
_uut7dzvjfiyd.BackgroundTransparency = 0.1
_uut7dzvjfiyd.Parent = _245rt8tj4e1r
_uut7dzvjfiyd.Active = true
_uut7dzvjfiyd.Draggable = true

local _nx305ortusrfmtc6 = Instance.new(_S["VUlDb3JuZXI="])
_nx305ortusrfmtc6.CornerRadius = UDim.new(0, 14)
_nx305ortusrfmtc6.Parent = _uut7dzvjfiyd

local _kiwje6o6dyhlw63 = Instance.new(_S["VGV4dExhYmVs"])
_kiwje6o6dyhlw63.Size = UDim2.new(1, 0, 0, 40)
_kiwje6o6dyhlw63.Position = UDim2.new(0, 0, 0, 12)
_kiwje6o6dyhlw63.Text = _S["6ISa5pys5Yqg6L295Zmo"]
_kiwje6o6dyhlw63.TextColor3 = Color3.new(1, 1, 1)
_kiwje6o6dyhlw63.BackgroundTransparency = 1
_kiwje6o6dyhlw63.Font = Enum.Font.SourceSansBold
_kiwje6o6dyhlw63.TextSize = 22
_kiwje6o6dyhlw63.Parent = _uut7dzvjfiyd

local _7tihfrj6tfotor = Instance.new(_S["VGV4dExhYmVs"])
_7tihfrj6tfotor.Size = UDim2.new(1, 0, 0, 25)
_7tihfrj6tfotor.Position = UDim2.new(0, 0, 0, 50)
_7tihfrj6tfotor.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="]
_7tihfrj6tfotor.TextColor3 = Color3.fromRGB(170, 170, 170)
_7tihfrj6tfotor.BackgroundTransparency = 1
_7tihfrj6tfotor.Font = Enum.Font.SourceSans
_7tihfrj6tfotor.TextSize = 14
_7tihfrj6tfotor.Parent = _uut7dzvjfiyd

local _id237klv2jpy = Instance.new(_S["VGV4dExhYmVs"])
_id237klv2jpy.Size = UDim2.new(1, 0, 0, 35)
_id237klv2jpy.Position = UDim2.new(0, 0, 0, 80)
_id237klv2jpy.Text = _S["UVHnvqQ6IA=="] .. _3s1k874b89f9
_id237klv2jpy.TextColor3 = Color3.fromRGB(100, 180, 255)
_id237klv2jpy.BackgroundTransparency = 1
_id237klv2jpy.Font = Enum.Font.SourceSansBold
_id237klv2jpy.TextSize = 20
_id237klv2jpy.Parent = _uut7dzvjfiyd

local _pjxylkkscllxid = false

local _43kfad55jt = Instance.new(_S["VGV4dEJ1dHRvbg=="])
_43kfad55jt.Size = UDim2.new(0, 20, 0, 20)
_43kfad55jt.Position = UDim2.new(0, 30, 0, 130)
_43kfad55jt.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
_43kfad55jt.Text = _S[""]
_43kfad55jt.TextColor3 = Color3.fromRGB(100, 255, 120)
_43kfad55jt.TextSize = 16
_43kfad55jt.Font = Enum.Font.SourceSansBold
_43kfad55jt.Parent = _uut7dzvjfiyd

local _890c02uzo1i97 = Instance.new(_S["VUlDb3JuZXI="])
_890c02uzo1i97.CornerRadius = UDim.new(0, 4)
_890c02uzo1i97.Parent = _43kfad55jt

local _647hm9hz3scl81u = Instance.new(_S["VGV4dExhYmVs"])
_647hm9hz3scl81u.Size = UDim2.new(0, 150, 0, 22)
_647hm9hz3scl81u.Position = UDim2.new(0, 58, 0, 129)
_647hm9hz3scl81u.Text = _S["5LiN5YaN5o+Q56S6"]
_647hm9hz3scl81u.TextColor3 = Color3.new(1, 1, 1)
_647hm9hz3scl81u.BackgroundTransparency = 1
_647hm9hz3scl81u.TextXAlignment = Enum.TextXAlignment.Left
_647hm9hz3scl81u.Font = Enum.Font.SourceSans
_647hm9hz3scl81u.TextSize = 14
_647hm9hz3scl81u.Parent = _uut7dzvjfiyd

_43kfad55jt.MouseButton1Click:Connect(function()
    _pjxylkkscllxid = not _pjxylkkscllxid
    _43kfad55jt.Text = _pjxylkkscllxid and _S["4pyT"] or _S[""]
end)

local function _xlv3m4ykyafz48ng(_l00kmm9rhav3)
    _l00kmm9rhav3.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    _l00kmm9rhav3.TextColor3 = Color3.new(1, 1, 1)
    _l00kmm9rhav3.Font = Enum.Font.SourceSansBold
    _l00kmm9rhav3.TextSize = 14
    _l00kmm9rhav3.AutoButtonColor = false
    local bc = Instance.new(_S["VUlDb3JuZXI="])
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = _l00kmm9rhav3

    _l00kmm9rhav3.MouseEnter:Connect(function()
        _l00kmm9rhav3.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
    end)
    _l00kmm9rhav3.MouseLeave:Connect(function()
        _l00kmm9rhav3.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    end)
end

local _m5t0c0tk5c = Instance.new(_S["VGV4dEJ1dHRvbg=="])
_m5t0c0tk5c.Size = UDim2.new(0.38, 0, 0, 42)
_m5t0c0tk5c.Position = UDim2.new(0.08, 0, 1, -58)
_m5t0c0tk5c.Text = _S["55u05o6l5L2/55So"]
_m5t0c0tk5c.Parent = _uut7dzvjfiyd
_xlv3m4ykyafz48ng(_m5t0c0tk5c)

_m5t0c0tk5c.MouseButton1Click:Connect(function()
    if not _hjalua8zwj9rzi() then return end
    if _pjxylkkscllxid then _bkn7u9jfmxda47() end
    _245rt8tj4e1r:Destroy()
    _n0e0eln9zq00q2nb()
end)

local _j0y4z39mst5hk = Instance.new(_S["VGV4dEJ1dHRvbg=="])
_j0y4z39mst5hk.Size = UDim2.new(0.46, 0, 0, 42)
_j0y4z39mst5hk.Position = UDim2.new(0.5, 0, 1, -58)
_j0y4z39mst5hk.Text = _S["6LSt5Lmw6K+35YqgUVHnvqQ="]
_j0y4z39mst5hk.Parent = _uut7dzvjfiyd
_xlv3m4ykyafz48ng(_j0y4z39mst5hk)

_j0y4z39mst5hk.MouseButton1Click:Connect(function()
    if not _hjalua8zwj9rzi() then return end

    pcall(function() setclipboard(_3s1k874b89f9) end)
    pcall(function()
        if syn and syn.write_clipboard then
            syn.write_clipboard(_3s1k874b89f9)
        end
    end)

    if _pjxylkkscllxid then _bkn7u9jfmxda47() end

    _j0y4z39mst5hk.Text = _S["576k5Y+35bey5aSN5Yi2IOKckw=="]
    _j0y4z39mst5hk.BackgroundColor3 = Color3.fromRGB(60, 150, 80)

    wait(0.6)

    _245rt8tj4e1r:Destroy()
    _n0e0eln9zq00q2nb()
end)
