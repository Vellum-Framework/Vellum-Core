Vellum = Vellum or {} -- Use existing table if exists or make a new one if it doesnt
Vellum.API = Vellum.API or {}
Vellum.APIListeners = Vellum.APIListeners or {}
Vellum.Loader = Vellum.Loader or {}
Vellum.Loader.AsyncJobs = Vellum.Loader.AsyncJobs or {}
Vellum.Net = Vellum.Net or {}
Vellum.Net.Handlers = Vellum.Net.Handlers or {}
require("gamemodes.Vellum-Framework.Vellum-Core.Server.VellumAPI.events")


function Vellum.RegisterAPI(APIName, APITable)
    if APIName == "" or APIName == nil or APITable == nil then
        return
    else
        Vellum.API[APIName] = APITable
    end
end

function Vellum.GetAPI(APIName)
    return Vellum.API[APIName]
end