

local extensions = {
	".png", ".jpg", ".jpeg", ".vtf", ".vmt",
	".wav", ".mp3", ".ogg",
	".ttf",
}

local roots = {
	"materials/havens",
	"sound/havens",
	"resource/fonts",
}

local function AddResourceDir(path)
	local files, dirs = file.Find(path .. "/*", "GAME")

	for _, name in ipairs(files) do
		local ext = string.GetExtensionFromFilename(name)

		if ext then
			ext = "." .. ext:lower()

			for _, allowed in ipairs(extensions) do
				if ext == allowed then
					resource.AddFile(path .. "/" .. name)
					break
				end
			end
		end
	end

	for _, dir in ipairs(dirs) do
		AddResourceDir(path .. "/" .. dir)
	end
end

for _, root in ipairs(roots) do
	AddResourceDir(root)
end
