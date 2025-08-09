.PHONY: open-webui n8n litellm

open-webui:
	docker compose up -d --pull always open-webui

n8n:
	docker compose up -d --pull always n8n

litellm:
	docker compose -f compose.litellm.yaml up -d --pull always