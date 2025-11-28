-- CONFIGURACIÓN
local duracionTotal = 180 -- 3 minutos
local tiempoInicio = tick()

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear interfaz
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LoadingScreen"
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Fondo negro
local frameNegro = Instance.new("Frame")
frameNegro.Size = UDim2.new(1, 0, 1, 0)
frameNegro.BackgroundColor3 = Color3.new(0, 0, 0)
frameNegro.Parent = screenGui

-- Barra
local barraProgreso = Instance.new("Frame")
barraProgreso.Size = UDim2.new(0, 0, 0.1, 0)
barraProgreso.Position = UDim2.new(0.5, -150, 0.5, -25)
barraProgreso.AnchorPoint = Vector2.new(0.5, 0.5)
barraProgreso.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barraProgreso.Parent = frameNegro

-- Texto %
local textoPorcentaje = Instance.new("TextLabel")
textoPorcentaje.Size = UDim2.new(0, 300, 0, 50)
textoPorcentaje.Position = UDim2.new(0.5, -150, 0.5, 25)
textoPorcentaje.AnchorPoint = Vector2.new(0.5, 0.5)
textoPorcentaje.BackgroundTransparency = 1
textoPorcentaje.TextColor3 = Color3.new(1, 1, 1)
textoPorcentaje.Font = Enum.Font.GothamBold
textoPorcentaje.TextSize = 28
textoPorcentaje.Text = "1%"
textoPorcentaje.Parent = frameNegro

-- Desactivar sonidos
local function desactivarSonidos()
	for _, objeto in pairs(workspace:GetDescendants()) do
		if objeto:IsA("Sound") then
			objeto.Volume = 0
			objeto:Stop()
		end
	end
end

desactivarSonidos()

-- LOOP
while true do
	local tiempoTranscurrido = tick() - tiempoInicio
	local progreso = math.min(tiempoTranscurrido / duracionTotal, 1)

	barraProgreso.Size = UDim2.new(progreso, 0, 0.1, 0)
	textoPorcentaje.Text = string.format("%d%%", math.floor(progreso * 100))

	if progreso >= 1 then
		break
	end

	task.wait(0.1)
end

-- Quitar pantalla
screenGui:Destroy()
