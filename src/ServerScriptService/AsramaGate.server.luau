-- Initialize discoveries before the gate; Init is idempotent.
require(script.Parent.Services.GateKeyService).Init()
require(script.Parent.Services.PrepCodeService).Init()
require(script.Parent.Services.GateService).Init()
