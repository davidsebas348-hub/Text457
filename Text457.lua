_G.NameTags = not _G.NameTags

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function borrarTags()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then

			local character = player.Character

			if character then
				local head = character:FindFirstChild("Head")

				if head then
					local tag = head:FindFirstChild("NombreTag")

					if tag then
						tag:Destroy()
					end
				end
			end
		end
	end
end

if not _G.NameTags then
	borrarTags()
	return
end

local function ponerNombre(character, player)

	if not _G.NameTags then
		return
	end

	if player == LocalPlayer then
		return
	end

	local head = character:WaitForChild("Head", 5)
	if not head then
		return
	end

	local viejo = head:FindFirstChild("NombreTag")
	if viejo then
		return
	end

	local gui = Instance.new("BillboardGui")
	gui.Name = "NombreTag"
	gui.Size = UDim2.new(0, 200, 0, 50)
	gui.StudsOffset = Vector3.new(0, 2.5, 0)
	gui.AlwaysOnTop = true
	gui.Parent = head

	local texto = Instance.new("TextLabel")
	texto.Size = UDim2.fromScale(1, 1)
	texto.BackgroundTransparency = 1
	texto.Text = player.DisplayName
	texto.TextColor3 = Color3.fromRGB(255, 0, 0)
	texto.TextStrokeTransparency = 0
	texto.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	texto.Font = Enum.Font.SourceSansBold
	texto.TextSize = 20
	texto.Parent = gui
end

local function conectarJugador(player)

	if player == LocalPlayer then
		return
	end

	if player.Character then
		ponerNombre(player.Character, player)
	end

	player.CharacterAdded:Connect(function(character)

		task.wait(0.1)

		if _G.NameTags then
			ponerNombre(character, player)
		end
	end)
end

for _, player in ipairs(Players:GetPlayers()) do
	conectarJugador(player)
end

if not _G.NameTagsAdded then
	_G.NameTagsAdded = Players.PlayerAdded:Connect(conectarJugador)
end

-- AUTO RELOAD CADA 60s
task.spawn(function()

	while _G.NameTags do

		for _, player in ipairs(Players:GetPlayers()) do

			if player ~= LocalPlayer then

				local character = player.Character

				if character then
					ponerNombre(character, player)
				end
			end
		end

		task.wait(60)
	end

end)
