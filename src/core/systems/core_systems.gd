class_name CoreSystems
extends RefCounted
## Lista dos sistemas do núcleo. Cada camada futura (C1, C2...) terá a sua
## lista parecida, com uma chave liga/desliga (plano §8).


## Registra todos os sistemas do núcleo na simulação, na ordem em que rodam.
static func register_all(sim: Simulation) -> void:
	WorldStreaming.register(sim)
	PlantingSystem.register(sim)
	EcologySystem.register(sim)
	if sim.config.has("field"):
		FieldSystem.register(sim)
	if sim.config.has("village"):
		VillageSystem.register(sim)
		Villagers.register(sim)
		if sim.config.has("settlements") and sim.config.has("field"):
			Settlements.register(sim)
	if sim.config.has("umbra"):
		UmbraSystem.register(sim)
