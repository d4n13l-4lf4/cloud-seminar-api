
local:
	dotenvx run -f .env.development -- uvicorn src.csapi.main:app --port 8089 --reload
docker:
	docker build --build-arg PORT=8089 -t daaghub/csapi:0.0.1-beta.1 .
run-docker:
	docker run --rm --env-file .env.docker -p 8089:8089 daaghub/csapi:0.0.1-beta.1