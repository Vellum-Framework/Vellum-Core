--- Will allow you to run a asynchronous function
---@param JobFunction function This is the function that will be ran
function Vellum.Loader.AsyncJobs.RunAsync(JobFunction)
    Vellum.Loader.AsyncJobs[#Vellum.Loader.AsyncJobs+1] = coroutine.create(JobFunction)
end

-- Only ever used by Vellum-Core
local function VellumTick()
    local jobs = Vellum.Loader.AsyncJobs
    local remaining = #jobs
    local i = 1

    while i <= remaining do
        local job = jobs[i]
        local ok, err = coroutine.resume(job)

        if not ok then
            table.remove(jobs, i)
            remaining = remaining - 1
        elseif coroutine.status(job) == "dead" then
            table.remove(jobs, i)
            remaining = remaining - 1
        else
            i = i + 1
        end
    end
end


local elapsedTime = 0
function OnTick(dt)
    VellumTick()

    elapsedTime = elapsedTime + dt
    if elapsedTime >= 1 then
        elapsedTime = 0
    end
end