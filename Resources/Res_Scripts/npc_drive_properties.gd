extends Resource
class_name NpcDriveProperties

enum DriveAggressions{Collectable, Calm, Aggresive}
@export var drive_aggression: DriveAggressions
@export var speed: float = 10.0
