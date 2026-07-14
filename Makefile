OVPN_DATA=./data/openvpn
SERVER_URL?=vpn.example.com

init:
	@echo "Initializing OpenVPN config..."
	docker-compose run --rm openvpn ovpn_genconfig -u udp://$(SERVER_URL)
	docker-compose run --rm openvpn ovpn_initpki

start:
	docker-compose up -d

stop:
	docker-compose down

add-client:
	@read -p "Client name: " name; \
	docker-compose run --rm openvpn easyrsa build-client-full $$name nopass; \
	docker-compose run --rm openvpn ovpn_getclient $$name > $$name.ovpn; \
	echo "✅ Client config saved to $$name.ovpn"

revoke-client:
	@read -p "Client name to revoke: " name; \
	docker-compose run --rm -e EASYRSA_BATCH=1 openvpn ovpn_revokeclient $$name remove

list-clients:
	docker-compose run --rm openvpn ovpn_listclients

logs:
	docker-compose logs -f openvpn
