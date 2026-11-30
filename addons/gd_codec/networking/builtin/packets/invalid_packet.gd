## Empty (Invalid) packet stub. Use this for when you need to reference a valid packet,
## but don't want any actual data to be used. Will push a warning when recieved.
class_name InvalidCNetPacket
extends CNetPacket
static var CODEC : PacketCodec = PacketCodec.new([], InvalidCNetPacket)
func _init() -> void:
	pass
func handle(peer:int):
	push_warning("Recieved an invalid packet: %s" % PacketRegistry.get_packet_codec(packet_id).key as String)
