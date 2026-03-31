extends Resource
class_name NpcDrivePropertiesRigid

enum DriveAggressions{Collectable, Calm, Aggresive}
@export var drive_aggression: DriveAggressions
@export var speed: float = 200000.0
## 1-100
@export var mass: float = 100.0
## 1-100
@export var linear_damp: float = 8
@export var angular_damp: float = 0.8
