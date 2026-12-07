Vellum = Vellum or {} -- Use existing table if exists or make a new one if it doesnt
Vellum.API = Vellum.API or {}
Vellum.APIListeners = Vellum.APIListeners or {}
Vellum.Loader = Vellum.Loader or {}
Vellum.Loader.AsyncJobs = Vellum.Loader.AsyncJobs or {}
Vellum.Net = Vellum.Net or {}
Vellum.Net.Handlers = Vellum.Net.Handlers or {}
Vellum.Players = Vellum.Players or {}
Vellum.Players.PlayerList = Vellum.Players.PlayerList or {}
Vellum.Webhooks = Vellum.Webhooks or {}
Vellum.Versioner = Vellum.Versioner or {}
Vellum.Print = Vellum.Print or {}
Vellum.Instance = Vellum.Instance or {}
Vellum.Database = Vellum.Database or {}
Vellum.CoreManifest = require("gamemodes.Vellum-Framework.Vellum-Core.Vellum-Manifest")
Vellum.Config = require("gamemodes.Vellum-Framework.Vellum-Core.config")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.database")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.print")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.webhooks")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.events")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.player")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.versioner")
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.instance")

--- This will register your API with Vellum so other scripts can access it.
---@param APIName string The name of your API this is how other scripts will be able to ask Vellum for your API
---@param APITable table The table of your API this is your actual API
function Vellum.RegisterAPI(APIName, APITable)
    if APIName == "" or APIName == nil or APITable == nil then
        return
    else
        Vellum.API[APIName] = APITable
    end
end

--- This will return the API table from a script
---@param APIName string The name of the API you want to get
---@return table -- Will return the API table
function Vellum.GetAPI(APIName)
    return Vellum.API[APIName]
end