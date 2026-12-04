
local:
	dotenvx run -f .env.development -- uvicorn src.csapi.main:app --port 8089 --reload