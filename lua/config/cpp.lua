local M = {}

-- Detect the available C++ compiler.
local function get_compiler()
	if vim.fn.executable("clang++") == 1 then
		return "clang++"
	elseif vim.fn.executable("g++") == 1 then
		return "g++"
	end

	return nil
end

local flags = table.concat({
	"-std=c++23",
	"-Wall",
	"-Wextra",
	"-Wpedantic",
	"-g",
}, " ")

local function project_root()
	local git = vim.fs.find(".git", {
		upward = true,
		path = vim.fn.expand("%:p:h"),
	})[1]
	if git then
		return vim.fs.dirname(git)
	end
	return vim.fn.getcwd()
end

local function ensure_directory(path)
	local dir = vim.fs.dirname(path)
	vim.fn.mkdir(dir, "p")
end

-- Executable is named after the containing directory (the exercise folder),
-- so main.cpp / foo.cpp / foo.h in the same folder all produce one binary.
local function output_path()
	local dir = vim.fn.expand("%:p:h")
	return vim.fs.joinpath(project_root(), "build", "bin", vim.fs.basename(dir))
end
-- local function output_path()
-- 	local dir = vim.fn.expand("%:p:h")
-- 	return vim.fs.joinpath(project_root(), "build", vim.fs.basename(dir))
-- end

-- Finds the entry-point file for this exercise: prefer a sibling main.cpp,
-- otherwise fall back to whatever .cpp is currently open (true single-file case).
local function entry_point(dir, current_file)
	local main = vim.fs.joinpath(dir, "main.cpp")
	if vim.fn.filereadable(main) == 1 then
		return main
	end
	return current_file
end

-- Recursively walks #include "..." lines starting from entry, pulling in any
-- sibling .cpp whose matching header is referenced. Stray files sitting in the
-- folder (scratch files, leftovers, unrelated mains) are ignored unless
-- something actually includes them.
local function local_sources(entry)
	local dir = vim.fn.fnamemodify(entry, ":h")
	local sources = { entry }
	local seen = { [entry] = true }
	local queue = { entry }

	while #queue > 0 do
		local current = table.remove(queue)
		if vim.fn.filereadable(current) == 1 then
			for _, line in ipairs(vim.fn.readfile(current)) do
				local header = line:match('#include%s*"([^"]+)"')
				if header then
					local base = header:gsub("%.[^.]+$", "")
					local cpp = vim.fs.joinpath(dir, base .. ".cpp")
					if not seen[cpp] and vim.fn.filereadable(cpp) == 1 then
						seen[cpp] = true
						table.insert(sources, cpp)
						table.insert(queue, cpp)
					end
				end
			end
		end
	end

	return sources
end

function M.build()
	local compiler = get_compiler()

	if not compiler then
		vim.notify(
			"No C++ compiler found. Install clang++ or g++.",
			vim.log.levels.ERROR
		)
		return false
	end

	vim.cmd("update")

	local file = vim.fn.expand("%:p")
	local dir = vim.fn.expand("%:p:h")
	local entry = entry_point(dir, file)
	local sources = local_sources(entry)
	local output = output_path()

	ensure_directory(output)

	local cmd = string.format(
		'%s %s -I"%s" %s -o "%s"',
		compiler,
		flags,
		dir,
		table.concat(
			vim.tbl_map(function(f)
				return '"' .. f .. '"'
			end, sources),
			" "
		),
		output
	)

	vim.notify("Building with " .. compiler .. "...", vim.log.levels.INFO)
	local result = vim.fn.system(cmd)

	if vim.v.shell_error ~= 0 then
		vim.notify(result, vim.log.levels.ERROR)
		return false
	end

	vim.notify("Build successful:\n" .. output, vim.log.levels.INFO)
	return true
end

function M.run()
	local output = output_path()

	if vim.fn.filereadable(output) == 0 then
		vim.notify("Executable does not exist. Build first.", vim.log.levels.WARN)
		return
	end

	vim.cmd("botright split")
	vim.cmd("resize 12")
	vim.cmd("terminal " .. vim.fn.shellescape(output))
	vim.cmd("startinsert")
end

function M.build_run()
	if M.build() then
		M.run()
	end
end

return M
