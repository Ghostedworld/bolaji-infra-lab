from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
	return {"status": "success", "message": "Phase 2 Docker API is online"}
